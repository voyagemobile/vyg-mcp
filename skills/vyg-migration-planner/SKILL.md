---
name: vyg-migration-planner
description: Map existing HubSpot, Klaviyo, Attentive, Postscript, or workflow automation setups into VYG Profiles (customer data warehouse), Flows, Email, SMS, and trained human-agent Conversations via VYG MCP (https://api.vyg.app/mcp). Runs non-destructive inventory and dry-run previews first, documents parity gaps honestly, and outputs a phased zero-downtime cutover plan.
---

# VYG Migration Planner

Inspect the connected VYG workspace and map an existing **HubSpot**, **Klaviyo**, **Attentive**, **Postscript**, or workflow automation setup into VYG Profiles (customer data warehouse), Flows, Email, SMS, and trained human-agent Conversations through `https://api.vyg.app/mcp`.

## Hard Migration Rules

- **Dry-run and preview first:** Never import contacts, import templates, overwrite suppressions, or turn on replacement flows until the user has reviewed the dry-run preview and confirmed the cutover checklist.
- **Suppressions before subscribers, always:** Never risk emailing or texting an opted-out contact. Always plan and verify suppression/opt-out imports (`import_email_contacts` `import_suppressions`, unsubscribed rows in `import_subscribers`) before importing subscribed audiences.
- **No secret collection in chat:** Never ask the user to paste a Klaviyo, HubSpot, Attentive, Postscript, or Shopify API key or password into chat. Third-party connections happen through `https://vyg.app` (Settings > Integrations) or OAuth links returned by `setup` (`connect_store`).
- **Be honest about gaps:** State clearly what VYG replaces natively via MCP today, what needs a custom webhook/event definition (`manage_data_source`), what belongs in `vyg.app` UI, and what (such as arbitrary back-office SaaS glue or CRM deal pipelines in HubSpot) should stay external or connect via webhooks.
- **VYG naming policy:** Call VYG Profiles a **customer data warehouse**. Describe **VYG Conversations** strictly as **trained human agents (real people)**, never AI, bots, or chatbots.

## Step 1: Inventory the target VYG workspace (read-only)

1. Call `list_tools`, `get_brand`, and `setup` (`status`) / `setup_status` to check account readiness and granted OAuth scopes.
2. Call `data_sources` (`list`), `email_setup` (`domains`, `address`, `deliverability`), `segments` (`list`), `campaigns` (`list`, `options`), `signup_forms` (`list`), and `companies` (`list`, for B2B accounts) to see what is already live in VYG.
3. Ask the user which source platform(s) they are migrating from (`Klaviyo`, `HubSpot`, `Attentive`, `Postscript`, a workflow automation tool, or a combination) and what exports or live connections are available.
4. **If migrating from Klaviyo and Klaviyo is connected in VYG:**
   - Call `klaviyo` (`guide`, `read`) to inspect existing lists, segments, flows, campaigns, templates, and 90-day metrics (read-only).
   - Call `klaviyo_import` with default **`dry_run: true`** to preview every mapped flow step, unmapped template variable, quality-gate failure, and manual-review gap while writing nothing.

## Step 2: Build the source-to-VYG architecture mapping

Use the matching platform map below and ground every target capability in what Step 1 confirmed is available on the brand's VYG account:

### A. Migrating from Klaviyo
| Klaviyo asset | VYG target | VYG MCP tools & notes |
|---|---|---|
| Profiles, events, orders | VYG Profiles (customer data warehouse) | Store connector (`setup` `connect_store`), VYG Web Pixel (`manage_data_source` `register_site`), custom sources (`manage_data_source` `create_source`). |
| Email templates & flows | VYG Email Templates & Draft Flows | Start with `klaviyo_import` (`dry_run: true`). After approval, run `klaviyo_import` (`dry_run: false`, `confirm: true`) to save templates as drafts; fix any unmapped variables via `manage_email_template`; verify visuals with `email_templates` (`preview` / `render`). |
| Sending domain & warm-up | VYG Verified Sending Domain | `email_setup` (`domains`, `deliverability`) -> `manage_email_setup` (`add_domain`, `recheck_domain`, `set_address`). Keep Klaviyo running in parallel during IP/domain warm-up rather than hard-cutting over cold. |
| Lists & suppressions | VYG Email Contacts & Suppressions | Preview with `import_email_contacts` (`preview`), load do-not-email list first (`import_suppressions`), then subscribed contacts (`import_contacts` with explicit `consent_attested: true`). |
| Segments | VYG Saved Segments | Inspect rule grammar with `segments` (`catalog`), validate sizes with `segments` (`estimate`), then create via `manage_segment` (`create`). |
| Campaigns & broadcasts | VYG Email Broadcasts | Check audience & credit cost via `email_broadcasts` (`audiences`, `audience_count`, `estimate`); draft via `manage_email_broadcast` (`create` with `draft: true`). |

### B. Migrating from HubSpot
| HubSpot asset | VYG target | VYG MCP tools & notes |
|---|---|---|
| Contacts & B2B Companies | VYG Profiles + B2B Companies | `companies` / `manage_company` (`upsert`, `link_contact` with roles), `import_email_contacts` for consented email audiences and suppressions. |
| Lifecycle stages & funnel | VYG Cockpit Milestones & Funnel | Read via `stats` (`milestones`, `milestone_trends`), preview/configure via `manage_milestones` and `manage_funnel` (`preview` before `save`). |
| Behavioral triggers & forms | VYG Web Pixel, Custom Events & Sign-Up Forms | `manage_data_source` (`register_site`, `create_source`, `create_event`), `manage_signup_form`, and event-driven `manage_campaign` flows. |
| Marketing email & nurture | VYG Email Templates, Broadcasts & Workflows | `manage_email_template`, `manage_email_broadcast`, `manage_campaign`. |
| Sales CRM deal board / pipelines | Parity note | Keep existing CRM pipeline or bridge deal-stage webhooks into VYG custom events (`manage_data_source` `create_source` + `create_event`) so VYG triggers email, SMS, and trained human-agent follow-up automatically. |

### C. Migrating from a workflow automation tool
| Existing workflow pattern | VYG target | VYG MCP tools & notes |
|---|---|---|
| Webhook ingestion & event normalization | VYG Custom Data Sources & Event Definitions | Replace fragile glue nodes with `manage_data_source` (`create_source` + `create_event`) feeding directly into VYG Profiles (customer data warehouse). |
| Scheduled polling & audience syncs | VYG Dynamic Segments | Replace cron sync jobs with real-time segment rules (`segments` `catalog`/`estimate` -> `manage_segment` `create`, refreshed within 15 minutes). |
| Multi-step email/SMS/agent messaging flows | VYG Native Event Flows | Rebuild triggers, waits, splits, and messaging steps inside `manage_campaign` (paused drafts) and `manage_email_broadcast`, removing custom retry/suppression glue code. |
| Non-marketing internal/back-office orchestration | Parity note | Keep the existing tool for internal finance, ERP, or non-customer system glue; have it emit clean customer events to a VYG custom data source webhook. |

### D. Migrating from Attentive or Postscript
| Attentive / Postscript asset | VYG target | VYG MCP tools & notes |
|---|---|---|
| SMS/MMS subscriber list & opt-outs | VYG SMS Subscribers (Consent-Safe Import) | Preview CSV/list with `import_subscribers` (`preview`) first; verify opted-out and blocked numbers stay unsubscribed; import with `consent_attested: true` only after explicit user attestation. |
| Pop-ups & list-building forms | VYG Sign-Up Forms | Audit existing embeds (`signup_forms` `embed_status`), draft compliant replacement forms (`manage_signup_form` `create_from_template`/`update_draft`), verify consent wording + STOP/HELP checklist before publishing. |
| Automated SMS journeys & blasts | VYG Campaigns & Scheduled SMS Blasts | Map triggers via `campaigns` (`options`), create paused drafts via `manage_campaign` (`create` / `create_blast`), and verify 8am to 8pm local quiet hours and 10DLC/short-code sender setup (`setup` `status`). |
| Checkout & buyer recovery replies | VYG Conversations (Trained Human Agents) | Replace automated keyword-tree or script replies with VYG Conversations `agent` steps where trained human agents answer real shopper questions by SMS. |

## Step 3: Output the Migration Parity Matrix & Risk Register

Present three clear tables to the user:

1. **Asset Mapping Table:** Source asset -> VYG target -> Migration method (automated MCP import, MCP draft rebuild, webhook/pixel setup, or vyg.app UI step) -> Status (`Ready`, `Needs prerequisite`, `Keep external`).
2. **Gap & Parity Register:** Unmapped template merge tags, unsupported trigger events, sender/10DLC registration lead times, domain warm-up schedules, or non-marketing features staying outside VYG.
3. **Deliverability & Consent Risk Checklist:** Suppression-first ordering, DMARC/SPF/DKIM verification, SMS compliance wording, and parallel-run double-send prevention (making sure legacy flows are paused at the exact cutover moment so customers never receive duplicate messages).

## Step 4: Deliver the 5-Phase Cutover Plan

Organize execution into five reversible phases:

1. **Phase 1: Data Warehouse Foundation (Zero customer impact)** - Connect store (`setup` `connect_store`), register VYG Web Pixel (`manage_data_source` `register_site`), create custom event definitions, and verify 14-day event flow via `data_sources` (`get`).
2. **Phase 2: Sender & Compliance Readiness** - Register and verify email sending domain + business postal address (`manage_email_setup`), confirm SMS sender registration in `vyg.app`, and import email/SMS suppressions first.
3. **Phase 3: Draft Rebuild & Visual QA** - Run `klaviyo_import` (if Klaviyo) or rebuild templates, segments, sign-up forms, and flows as **paused drafts** using **`vyg-workflow-builder`**. Verify desktop/mobile email renders and segment size parity against source counts.
4. **Phase 4: Warm-Up & Shadow Validation** - Ramp email volume on high-engagement segments under VYG warm-up caps (`email_setup` `deliverability`), send test copies (`send_email_template` `test_send`), and confirm attribution/event journeys (`campaigns` `journey`).
5. **Phase 5: Human-Approved Cutover & Legacy Sunset** - One flow at a time, pause the legacy tool's flow/form, explicitly confirm and activate the matching VYG draft (`confirm_activation: true` / `confirm_send: true`), monitor delivery and skip reasons (`campaigns` `activity`, `stats`), and retire the legacy subscription once overlap reaches zero.

## Step 5: Optional Execution Handoff

Ask the user which phase they want to run first. Do not execute any write call (`klaviyo_import` with `dry_run: false`, `import_email_contacts`, `import_subscribers`, `manage_data_source`, `manage_email_setup`, `manage_segment`, or `manage_campaign`) without an explicit confirmation in this session. Hand off workflow and template drafting directly to **`vyg-workflow-builder`**.
