---
name: vyg-attribution-and-website-setup
description: Connect any website pixel, store connector, REST API, or signed webhook into VYG Profiles (customer data warehouse), verify 6-model multi-touch attribution and Meta CAPI readiness, and audit or draft email, SMS, workflows, and trained human-agent conversations through VYG MCP (https://api.vyg.app/mcp) without leaving chat.
---

# VYG Attribution and Website Setup

Guide a developer or growth operator from zero to a live unified customer data stack over `https://api.vyg.app/mcp`: connect any website pixel and REST API or webhook source into **VYG Profiles** (customer data warehouse), verify event ingestion and identity stitching, configure and inspect **6-model multi-touch attribution** and **Meta CAPI** readiness, and audit or launch **Email**, **SMS**, **Workflows**, and **VYG Conversations** handled by trained human agents (real people) directly from chat.

## Hard Safety and Terminology Rules

1. **Discover capabilities first:** Call `list_tools`, `get_brand`, and `setup` (`action: "status"`) before making recommendations or proposing writes. Report any missing OAuth scope cleanly instead of guessing.
2. **Never collect secrets in chat:** Never ask the user to paste passwords, VYG `vyg_` API keys, webhook signing secrets, Meta CAPI access tokens, Shopify keys, or payment card details into chat. API keys, signing secrets, and third-party ad integrations are managed inside `https://vyg.app` (Settings).
3. **Confirm before every state change:** Ask for explicit in-session user approval before calling `manage_data_source`, `manage_funnel`, `manage_milestones`, `manage_email_setup`, `manage_email_template`, `manage_email_broadcast`, `manage_signup_form`, or `manage_campaign`. Draft first; never activate flows, publish forms, or send live email/SMS messages without a separate explicit confirmation matching the server's safety flags (`confirm_activation: true`, `confirm_send: true`, `confirm_live_change: true`, `confirm: true`).
4. **VYG naming policy:**
   - Always call **VYG Profiles** a **customer data warehouse** (never "CDP" in public or executive prose).
   - Always describe **VYG Conversations** as handled by **trained human agents (real people)**, never AI, bots, or chatbots. Over MCP, conversation tools are strictly read-only.

## Step 1: Audit Current Workspace and Connected Sources (Read-Only)

Run these read-only tools first (skipping any omitted from `list_tools` and noting the missing scope):

1. `get_brand` and `setup` (`action: "status"`) to inspect the registered website domain, business model, connected apps, and remaining setup items.
2. `data_sources` (`action: "list"`, `include: ["health", "event_types"]`) to list connected stores, VYG Web Pixel status, custom webhook sources, 14-day event counts, and active event types.
3. `site_scan` (runs against the brand's registered website only) to detect storefront platform, existing forms, and tags.

If the user has not authenticated to `https://api.vyg.app/mcp`, direct them to complete OAuth 2.1 browser sign-in on `https://vyg.app` (or create a workspace first at `https://www.vyg.ai/signup/assistant` or via `https://api.vyg.app/mcp/start`) and stop until connected.

## Step 2: Connect Website Pixel, Store, REST API, and Signed Webhooks

Choose every ingestion path that matches the user's stack and confirm with the user before running any write call:

### Path A: VYG Web Pixel (Any Website or Custom Storefront)
1. If `web_pixel` is not yet registered, ask the user to confirm their root website domain (for example `example.com`) and call `manage_data_source` (`op: "register_site"`, `domain: "example.com"`, requires `integrations:write`).
2. Fetch the live installation snippet via `data_sources` (`action: "get"`, `source_id: "web_pixel"`, `include: ["setup"]`).
3. Provide the exact public `<head>` script tag (requires zero API key; `data-site-key` is the registered domain):
   ```html
   <script src="https://cdp.vyg.app/cdp/vyg.js" data-site-key="yourdomain.com" defer></script>
   ```
4. Share optional browser tracking calls for custom milestones, identity stitching, and page variant tests:
   ```html
   <script>
     window.vyg = window.vyg || [];
     window.vyg.push(['track', 'demo_requested', { source: 'pricing' }]);
     window.vyg.push(['identify', { email: 'alex@example.com', phone: '+15551234567' }]);
     window.vyg.push(['set', 'variant', 'hero-b']);
   </script>
   ```
   Note: Shopify stores use the pixel installed through the VYG Shopify app (`setup` `connect_store`).

### Path B: Native Store and Platform Connectors
- For Shopify, Whop, WooCommerce, BigCommerce, or Zendesk SMS, inspect connection links via `setup` (`connect_store`) or `data_sources` (`get`), and guide the user to finish OAuth or plugin setup in `https://vyg.app` (Settings > Integrations).

### Path C: Signed Custom Webhooks (Any App, Backend, or Billing System)
1. Confirm the source name and event schema with the user.
2. Create the custom data source via `manage_data_source` (`op: "create_source"`, requires `providers:write`), then define each incoming event via `manage_data_source` (`op: "create_event"`), mapping customer email/phone and order or record ID.
3. Inspect the webhook endpoint URL and event schema via `data_sources` (`action: "get"`, `source_id: "<id>"`, `include: ["setup", "events"]`). Direct the user to copy the HMAC signing secret directly from `https://vyg.app` (Settings > Data sources), since MCP setup responses never expose signing secrets.

### Path D: Direct Server-Side REST API Event Ingestion
- For backend services sending custom events (for example shipments, trial activations, or subscription renewals), guide the developer to batch up to 50 events (256 KB max per request) to `POST https://cdp.vyg.app/cdp/events` using a `vyg_` API key created in `https://vyg.app` Settings (OAuth access tokens are rejected with `401` on this route):
  ```bash
  curl -sS -X POST "https://cdp.vyg.app/cdp/events" \
    -H "Content-Type: application/json" \
    -H "Authorization: Bearer $VYG_API_KEY" \
    -d '{"events":[{"eventType":"orderShipped","profileId":"customer_123","properties":{"orderId":"5678","carrier":"ups"}}]}'
  ```
- Remind the developer to omit `scope`, `shopDomain`, and `source` in the batch body; VYG returns `202 Accepted` with `accepted` and per-event `rejected[]` JSON paths.

## Step 3: Verify Profiles Customer Data Warehouse Health

After the user installs the pixel or fires test events, verify data arrival inside VYG Profiles:

1. Call `data_sources` (`action: "get"`, `source_id: "web_pixel"` or custom `source_id`, `include: ["health", "activity", "event_types"]`) to confirm 14-day received counts, daily event volume, and zero stuck processing backlog.
2. Call `customers` (`fields`, `status`), `companies` (`list`, for B2B accounts), `segments` (`list`, `catalog`), and `cdp_insights_propensity` (`read`) to confirm unified profiles, stitched identities, and segment availability.
3. Report an explicit verification checklist:
   - Events arriving in the last 14 days (exact counts from `data_sources`)
   - Core events present (`page_viewed`, checkout/signup events, order/conversion events)
   - Identity coverage (email/phone stitching and profile readiness)
   - Any missing source or schema fix needed before relying on attribution

## Step 4: Configure and Inspect 6-Model Multi-Touch Attribution and Meta CAPI

### A. 6-Model Multi-Touch Attribution
1. Call `get_attribution`, `get_website_breakdown`, and `stats` (`acquisition`, `milestones`, `milestone_trends`) to inspect live channel and campaign credit.
2. Explain and compare VYG's 6 shipped multi-touch attribution models across 1-day, 7-day, 14-day, and 30-day lookback windows:
   - **First-Click:** Credits the initial discovery touchpoint.
   - **Last-Click:** Credits the final touchpoint before conversion.
   - **Last Non-Direct:** Credits the last non-direct marketing touchpoint.
   - **Linear:** Splits conversion credit equally across all touchpoints in the window.
   - **7-Day Time-Decay:** Weights touchpoints closer to conversion higher using a 7-day decay curve.
   - **40/20/40 Position-Based:** Assigns 40% to first touch, 40% to last touch, and 20% across middle touches.
3. Surface `vyg_channels` holdout readouts (when available in `get_attribution`) alongside website traffic breakdowns (`get_website_breakdown`) so the user sees incremental channel lift alongside model splits.
4. If the user wants to customize Cockpit funnel stages or SaaS/commerce milestones, preview changes first with `manage_funnel` (`preview` before `save`) and `manage_milestones` (requiring explicit user confirmation and `insights:write`).

### B. Meta Conversions API (Meta CAPI) Readiness
1. Check whether Meta Ads / Meta CAPI appears in `data_sources` (`list`) and `setup` (`status`).
2. If Meta CAPI is not yet connected, guide the user to connect their Meta ad account and pixel inside `https://vyg.app` (Settings > Integrations) so VYG forwards deduplicated server-side conversion events from the customer data warehouse and Web Pixel into Meta CAPI. Never ask for Meta access tokens in chat.
3. Verify event and identity prerequisites for strong Meta Event Match Quality: active Web Pixel firing on key conversion pages, server-side or store purchase events arriving in Profiles, and consistent order/event IDs for browser + server deduplication.

## Step 5: Audit and Draft Email, SMS, Workflows, and Human Conversations Without Leaving Chat

Once Profiles, attribution, and Meta CAPI prerequisites are verified, run a fast readiness check across all four activation channels and offer paused drafts with explicit confirmation gates:

| Channel | Read-Only Audit Tools | Draft-First Build Path (Confirmation Required) |
|---|---|---|
| **Email** | `email_setup` (`domains`, `address`, `deliverability`), `email_templates` (`list`), `email_broadcasts` (`list`) | Verify SPF/DKIM/DMARC/BIMI via `manage_email_setup`; draft templates (`manage_email_template`) and review-queue broadcasts (`manage_email_broadcast` `draft: true`); visually inspect via `email_templates` (`preview` / `render`); live sends require `confirm_send: true` and brand-admin role. |
| **SMS & Sign-Up Forms** | `setup` (`status`), `signup_forms` (`list`, `embed_status`, `stats`) | Confirm 10DLC/short-code sender registration; draft compliant forms (`manage_signup_form`) and paused SMS blasts (`manage_campaign` `create_blast`); publish/activate only after explicit confirmation. |
| **Event-Driven Workflows** | `campaigns` (`list`, `options`, `activity`), `segments` (`list`, `estimate`) | Inspect live brand triggers and filters via `campaigns` (`options`); create paused draft workflows via `manage_campaign` (`op: "create"`); activate only in a separate confirmed step (`set_status: "active"`, `confirm_activation: true`). |
| **Human-in-the-Loop Conversations** | `conversations` (`insights`, `find`), `get_checkout_purchase_likelihood` | Read recurring shopper questions and checkout hesitations surfaced by trained human agents (real people). Add an `agent` step in paused workflows with clear opening prompts and human-agent guidance notes; never script customer replies or describe Conversations as AI or a chatbot. |

## Step 6: Deliver the Setup Receipt and Next Skill Handoff

Summarize what is live, what is pending user action in `https://vyg.app`, and exact tool citations for every verified count:

1. **Connected Sources & Profiles Health:** Store connectors, Web Pixel status, custom webhook sources, and 14-day event counts (`data_sources`).
2. **Attribution & Meta CAPI Status:** Active models/windows inspected (`get_attribution`, `get_website_breakdown`), funnel/milestone status, and Meta CAPI connection/match-quality checklist.
3. **Channel Activation Readiness:** Email deliverability, SMS sender/form readiness, paused workflow drafts created, and top human-agent conversation insights (`conversations`).
4. **Recommended Next Skill Handoff:**
   - For a full 6-pillar rubric-scored optimization blueprint, hand off to **`vyg-stack-audit`**.
   - To design, preview, and launch paused email, SMS, workflow, and human-agent conversation drafts, hand off to **`vyg-workflow-builder`**.
   - To migrate off Klaviyo, HubSpot, Attentive, Postscript, or a workflow automation tool, hand off to **`vyg-migration-planner`**.
