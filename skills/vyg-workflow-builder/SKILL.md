---
name: vyg-workflow-builder
description: Build and preview event-driven email, SMS, and trained human-agent conversation workflows, email templates, broadcasts, sign-up forms, and discounts in VYG via MCP (https://api.vyg.app/mcp). Always checks live brand composer options, creates paused drafts first, previews audience counts and credit costs, and requires explicit in-session user confirmation before activating or sending anything.
---

# VYG Workflow Builder

Design, preview, and draft event-driven workflows, email templates, email broadcasts, SMS blasts, sign-up forms, and discounts on the connected VYG brand through `https://api.vyg.app/mcp`.

## Hard Safety Rules

1. **Draft and preview first, always:** Never activate a campaign, publish a sign-up form, edit a live flow/template, or schedule/send an email or SMS blast in the same step as creating it.
2. **Use only live brand options:** Before proposing or building any campaign node, trigger, filter, discount rule, or audience, inspect what the brand actually has via `campaigns` (`action: "options"`), `segments` (`list`), `email_broadcasts` (`audiences`), and `email_setup` (`domains`). Never invent triggers, node types, or filter fields.
3. **Explicit in-session confirmation before every state change:** Show the full plan (trigger, filters, wait steps, channel, exact message copy, audience count, and prepaid cost estimate) and wait for a clear human "yes" before any write call. Activation, live edits, and live sends require a separate, explicit confirmation step matching the server's confirmation flags (`confirm_activation: true`, `confirm_live_change: true`, `confirm_send: true`, `confirm: true`).
4. **OAuth required for writes:** VYG write tools require OAuth 2.1 sign-in with the matching write scope (`campaigns:write`, `integrations:write`, `signup_forms:write`, `discounts:write`, `segments:write`). If a write returns `401` or `insufficient_scope`, guide the user through re-authorizing `https://api.vyg.app/mcp` via browser OAuth and never ask for an API key or password.
5. **VYG Conversations accuracy:** When configuring an `agent` step (VYG Conversations), remember that trained human agents (real people) send and respond to messages. Draft clear opening messages and agent guidance notes, never script customer replies, and never describe Conversations as AI, a bot, or a chatbot.

## Step 1: Check capabilities and prerequisites

1. Call `list_tools` to confirm the write tools available on this session (`manage_campaign`, `manage_email_template`, `send_email_template`, `manage_email_broadcast`, `manage_signup_form`, `manage_segment`, `create_discount`).
2. Inspect the brand's current state before designing:
   - For **event-driven workflows or SMS/WhatsApp/Telegram campaigns:** call `campaigns` with `action: "list"` (avoid duplicating an active or recently paused flow) and `action: "options"` (pass the chosen trigger event to fetch valid audience filter fields, discount rules, message variables, and allowed node types).
   - For **email templates or email broadcasts:** call `email_setup` (`domains`, `address`) to verify at least one verified sending domain and a saved postal address exist, `email_templates` (`list`), and `email_broadcasts` (`audiences`).
   - For **sign-up forms:** call `signup_forms` (`list`, `embed_status`).
   - For **customer segments:** call `segments` (`list`, `catalog`).
3. If a requested channel or node type is missing from `campaigns` (`options`) or requires an unverified sending domain, stop and tell the user exactly what prerequisite is missing rather than substituting a different channel.

## Step 2: Design the workflow and run pre-build previews

Present a structured plan to the user before making any write call:

- **Goal and trigger:** Exact trigger event (from `campaigns` `options`) or send schedule (`starts_at` / `send_at`).
- **Audience and suppression rules:** Target segment or filters (preview size with `segments` `estimate` or `email_broadcasts` `audience_count`), plus exclusions so customers who already converted or opted out are not messaged.
- **Step sequence:** Wait delays, channel steps (`email`, `sms`, or `agent` for trained human-agent Conversations), optional A/B variants, and optional discount rule.
- **Exact copy:** Complete subject line, preview text, HTML/plain-text body (for email), or SMS opening message and human-agent guidance (for SMS/Conversations). Check copy for zero em dashes and honest, brand-accurate claims.
- **Pre-send cost and compliance check:** Run `email_broadcasts` (`estimate`) or `credits` (`estimate`) when preparing a broadcast or blast, and confirm consent wording / STOP & HELP requirements for SMS forms.

Ask the user to approve creating the paused draft.

## Step 3: Build paused drafts only (after user approval)

Choose the matching VYG MCP tool path:

### Path A: Event-driven flow or scheduled SMS blast
1. Optional discount: if no existing discount rule in `campaigns` (`options`) fits and the user approved creating one, call `create_discount` (`discounts:write`).
2. Create paused draft:
   - Event flow: `manage_campaign` with `op: "create"` (creates a **paused draft**; sends nothing).
   - Scheduled SMS blast: `manage_campaign` with `op: "create_blast"` (creates a **paused draft**; sends nothing).
   - Clone existing flow: `manage_campaign` with `op: "duplicate"`.
3. Refine paused draft steps, schedule, filters, holdout, re-entry, or variants with `manage_campaign` (`op: "update"`), keeping status paused.

### Path B: Email template and email broadcast
1. Create draft template: `manage_email_template` (`create`) or edit an unpublished draft (`update`). Drafts cannot send until approved.
2. Visually verify: call `email_templates` (`preview` and, if available, `render`) to check desktop (640px) and mobile (375px) rendering and resolve all quality-check issues before asking to publish.
3. Optional test copy: with user approval, call `send_email_template` (`test_send`) to send one test copy to the signed-in user's own email address.
4. Draft broadcast: create a review-queue draft via `manage_email_broadcast` (`create` with `draft: true`). Note that scheduling a live broadcast (`confirm_send: true`) requires a brand admin role and a live approved template.

### Path C: Sign-up form and segment
1. Draft segment: preview with `segments` (`estimate`), then create with `manage_segment` (`create`) after user approval.
2. Draft form: create with `manage_signup_form` (`create_from_template`) and edit with `update_draft`. Nothing shows to shoppers until published and every channel compliance check passes.

## Step 4: Return the review summary and separate activation gate

After creating the draft, report:

1. Draft ID, name, status (`paused` / `draft`), and direct editor link in VYG (`editor_url` returned by the tool, or `https://vyg.app`).
2. Exact steps, filters, variants, and preview diagnostics checked.
3. Clear statement: **"Nothing is live or sending yet."**

### Separate activation / send confirmation step (never automatic)

Only if the user explicitly asks to activate, publish, or schedule the send right now:

1. Ask one direct confirmation question summarizing:
   - What will go live (name, channel, audience size, schedule, and estimated prepaid credit cost).
   - Whether it edits an active asset or sends to real customers.
2. Wait for explicit in-session approval, then call the single matching action with its required safety flag:
   - Campaign activation: `manage_campaign` `update` with `set_status: "active"` and `confirm_activation: true` (never batched with unrelated mutations).
   - Live campaign edit: `confirm_live_change: true`.
   - Email template publish: `send_email_template` `approve` with `confirm: true`.
   - Live email broadcast schedule/resume: `manage_email_broadcast` `create`/`resume` with `confirm_send: true` (brand admin only).
   - Sign-up form publish: `manage_signup_form` `publish` (enforces full consent checklist).
3. Never treat approval from a prior session or a general instruction like "build and launch everything" as blanket confirmation for live customer sends.
