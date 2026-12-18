# VYG MCP

Connect any website, store, or API into a unified **customer data warehouse** (VYG Profiles), **6-model multi-touch attribution**, **Meta CAPI**, **email**, **SMS**, **event-driven workflows**, and **trained human-agent conversations** directly from Claude, ChatGPT, Claude Code, Cursor, Windsurf, Codex, Grok, Cline, or any Streamable HTTP MCP client.

- **Official MCP Registry ID:** `ai.vyg/mcp` (`v1.2.0`)
- **Account MCP Endpoint:** `https://api.vyg.app/mcp` (Streamable HTTP, OAuth 2.1 + PKCE + DCR + CIMD)
- **Public Onboarding Endpoint:** `https://api.vyg.app/mcp/start` (Streamable HTTP, passwordless 6-digit email code signup)
- **Standalone `@vyg/events` SDK (MIT, Dual ESM + CJS):** [https://github.com/voyagemobile/vyg-events](https://github.com/voyagemobile/vyg-events) (`npm install github:voyagemobile/vyg-events`, zero-dependency HMAC-SHA256 event signing, Meta CAPI `event_id` deduplication, and timing-safe webhook verification)
- **Standalone `@vyg/pixel` Browser & TS SDK (MIT, GPC-Aware):** [https://github.com/voyagemobile/vyg-pixel](https://github.com/voyagemobile/vyg-pixel) (`npm install github:voyagemobile/vyg-pixel`, zero-dependency first-party attribution, GPC & consent ad-ID gating, AI referral classification, and Meta CAPI `event_id` pairing)
- **Node.js & TypeScript Starters (MIT, 10 Templates):** [https://github.com/voyagemobile/vyg-starters](https://github.com/voyagemobile/vyg-starters) (`@vyg/events-client`, Next.js, Webflow/Framer, Segment/RudderStack bridge, Google/TikTok/Meta CAPI attribution, Postgres CDC sync, Klaviyo/Omnisend CSV CLI, Resend & Loops adapters, Stripe PLG webhooks)
- **MCP Hub, Playbooks & Tool Catalog:** [https://www.vyg.ai/mcp](https://www.vyg.ai/mcp) | [23 Runnable Playbooks](https://www.vyg.ai/mcp/use-cases) | [All 55 Tools](https://www.vyg.ai/mcp/tools)
- **6-Model Attribution & Stack Calculator:** [https://www.vyg.ai/attribution](https://www.vyg.ai/attribution) | [15-Tool Stack Savings Calculator](https://www.vyg.ai/tools/stack-consolidation-calculator)
- **Buyer Guides & Comparisons:** [All Comparisons](https://www.vyg.ai/compare) | [Best Marketing MCP Servers](https://www.vyg.ai/compare/best-marketing-mcp-servers) | [Best Resend Alternatives](https://www.vyg.ai/compare/best-resend-alternatives) | [Best Loops Alternatives](https://www.vyg.ai/compare/best-loops-alternatives) | [Best Klaviyo Alternatives](https://www.vyg.ai/compare/best-klaviyo-alternatives)
- **Connect Guide:** [https://www.vyg.ai/connect](https://www.vyg.ai/connect)
- **API & AI Documentation:** [https://docs.vyg.ai/ai](https://docs.vyg.ai/ai)
- **Glama Connector Listing:** [https://glama.ai/mcp/connectors/ai.vyg/mcp](https://glama.ai/mcp/connectors/ai.vyg/mcp)
- **Privacy & Terms:** [https://www.vyg.ai/privacy](https://www.vyg.ai/privacy) | [https://www.vyg.ai/terms](https://www.vyg.ai/terms)

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-voyagemobile-vyg-mcp-e41f2848/badge.svg)](https://www.tensorblock.co/mcp/servers/github-voyagemobile-vyg-mcp-e41f2848)

[![VYG MCP connector](https://glama.ai/mcp/connectors/ai.vyg/mcp/badges/score.svg)](https://glama.ai/mcp/connectors/ai.vyg/mcp)

---

## 3-Minute End-to-End Quickstart

Go from connecting your AI client to a live customer data warehouse, 6-model attribution, Meta CAPI check, and draft email/SMS/workflow activation in three minutes without pasting API keys into chat.

### Minute 1: Connect Your MCP Client

| Scenario | Endpoint | Authentication |
|---|---|---|
| Existing VYG account | `https://api.vyg.app/mcp` | OAuth 2.1 (browser sign-in, no API keys in chat) |
| New VYG user (sign up in chat) | `https://api.vyg.app/mcp/start` | None (verifies work email with a 6-digit code, then hands off to `https://api.vyg.app/mcp`) |

Pick your client below, connect `https://api.vyg.app/mcp`, and approve OAuth 2.1 in your browser.

### Minute 2: Connect Website Pixel and APIs into Profiles (Customer Data Warehouse)

Ask your connected assistant:

> "Register my website `yourdomain.com` for the VYG Web Pixel, show me the `<script>` tag and server-side event ingestion curl, and verify my connected data sources and 14-day event health."

- **Website Pixel (`vyg.js` and `@vyg/pixel`):** Generated via `manage_data_source` (`op: "register_site"`) with zero API keys needed on the frontend, or installed directly as the standalone zero-dependency [`@vyg/pixel`](https://github.com/voyagemobile/vyg-pixel) browser/TS SDK with built-in GPC enforcement, consent gating, and AI referral detection:
  ```html
  <script src="https://cdp.vyg.app/cdp/vyg.js" data-site-key="yourdomain.com" defer></script>
  ```
- **Custom Signed Webhooks:** Created via `manage_data_source` (`op: "create_source"`, `op: "create_event"`) for WooCommerce, BigCommerce, Checkout Champ, or any custom app, with the standalone zero-dependency [`@vyg/events`](https://github.com/voyagemobile/vyg-events) SDK for canonical HMAC-SHA256 signing and verification.
- **Server-Side REST API Events:** Batch up to 50 events (256 KB max) to `POST https://cdp.vyg.app/cdp/events` using a `vyg_` API key created in `https://vyg.app` Settings (`202 Accepted` with per-event validation paths).

### Minute 3: Verify 6-Model Attribution, Meta CAPI, and Activate Channels

Ask your connected assistant:

> "Compare my 6-model multi-touch attribution across 7d and 30d windows, check Meta CAPI and email domain deliverability, review top shopper questions from trained human agents in Conversations, and draft a paused win-back workflow without activating it."

Your assistant calls read-only analytics (`get_attribution`, `get_website_breakdown`, `stats`, `email_setup`, `conversations`) and creates paused drafts (`manage_campaign`, `manage_email_template`, `manage_email_broadcast`, `manage_signup_form`) behind explicit in-session confirmation gates.

---

## Client Setup Instructions

### Claude (claude.ai and Claude Desktop)

**Native Remote Connector (recommended):**

1. Open **Settings -> Connectors**.
2. Select **Add custom connector**.
3. Enter name `VYG` and URL `https://api.vyg.app/mcp` (or `VYG Start` with `https://api.vyg.app/mcp/start` to sign up from chat).
4. Save, complete browser OAuth 2.1 sign-in, and enable the connector in your conversation.

**Local JSON Bridge (`claude_desktop_config.json`):**

If your desktop environment requires a local stdio bridge, copy [`configs/claude-desktop.json`](configs/claude-desktop.json):

```json
{
  "mcpServers": {
    "vyg": {
      "command": "npx",
      "args": [
        "-y",
        "mcp-remote",
        "https://api.vyg.app/mcp"
      ]
    }
  }
}
```

### ChatGPT

1. Open **Settings -> Connectors** (enable **Developer Mode** under Advanced Settings if prompted for custom remote MCP servers).
2. Add a connector named `VYG` with URL `https://api.vyg.app/mcp` and **OAuth** authentication (or `https://api.vyg.app/mcp/start` with authentication disabled for new account signup).
3. Save, complete browser OAuth 2.1 sign-in on `https://vyg.app`, and enable `VYG` in chat.

### Claude Code

Run [`configs/claude-code.sh`](configs/claude-code.sh) or register directly:

```bash
# Existing VYG account (OAuth 2.1)
claude mcp add --transport http vyg https://api.vyg.app/mcp

# New VYG signup (no auth required)
claude mcp add --transport http vyg-start https://api.vyg.app/mcp/start
```

Run `/mcp` inside Claude Code to verify the connection and complete browser OAuth sign-in.

### Claude Plugin (`v1.2.0`, MCP Connector + 5 Built-In Skills)

This repository ships as a validated Claude Plugin (`.claude-plugin/plugin.json`, `.mcp.json`, and `skills/`) bundling the remote `vyg` MCP connector (`https://api.vyg.app/mcp`) with five marketing-stack skills:

- **`vyg-attribution-and-website-setup`:** Connect website pixel (`vyg.js`), store connectors, REST API, and signed webhooks into VYG Profiles (customer data warehouse), verify 6-model multi-touch attribution and Meta CAPI readiness, and audit or draft email, SMS, workflows, and trained human-agent conversations without leaving chat.
- **`vyg-email-migration`:** Dedicated end-to-end migration playbook for Resend, Loops (`loops.so`), Klaviyo, and Omnisend into VYG Profiles (`$0/mo` ClickHouse customer data warehouse), 6-model attribution, Meta CAPI, `$5/10k` verified SES email, SMS, Workflows, and trained human-agent Conversations with fail-closed suppression imports first.
- **`vyg-stack-audit`:** Read-only 6-pillar audit of your customer data warehouse, email deliverability, SMS, sign-up forms, workflows, and trained human-agent conversation insights with rubric-scored recommendations.
- **`vyg-workflow-builder`:** Draft-first builder for event-driven email, SMS, and trained human-agent conversation workflows, email templates, broadcasts, sign-up forms, and discounts with strict pre-send preview and confirmation gates.
- **`vyg-migration-planner`:** End-to-end migration planner mapping Resend, Loops (`loops.so`), Klaviyo, Omnisend, HubSpot, Segment, Triple Whale, Northbeam, Attentive, Postscript, or workflow automation setups into VYG Profiles (`$0/mo` ClickHouse customer data warehouse), 6-model Attribution, `$5/10k` Email, SMS, Workflows, and trained human-agent Conversations.

Install in Claude Code:

```bash
/plugin install vyg --marketplace voyagemobile/vyg-mcp
```

Or test locally from a checkout:

```bash
claude --plugin-dir .
```

### Cursor

**One-click install (existing account):**
[Install VYG in Cursor](https://cursor.com/en/install-mcp?name=vyg&config=eyJ1cmwiOiJodHRwczovL2FwaS52eWcuYXBwL21jcCJ9)

**One-click install (new user signup):**
[Install VYG Start in Cursor](https://cursor.com/en/install-mcp?name=vyg-start&config=eyJ1cmwiOiJodHRwczovL2FwaS52eWcuYXBwL21jcC9zdGFydCJ9)

**Manual config (`.cursor/mcp.json` or `~/.cursor/mcp.json`):**

Copy [`configs/cursor-mcp.json`](configs/cursor-mcp.json):

```json
{
  "mcpServers": {
    "vyg": {
      "url": "https://api.vyg.app/mcp"
    }
  }
}
```

### Windsurf

Copy [`configs/windsurf-mcp.json`](configs/windsurf-mcp.json) into `~/.codeium/windsurf/mcp_config.json` (macOS/Linux) or `%USERPROFILE%\.codeium\windsurf\mcp_config.json` (Windows), then click **Refresh** in Cascade's MCP menu:

```json
{
  "mcpServers": {
    "vyg": {
      "serverUrl": "https://api.vyg.app/mcp"
    }
  }
}
```

### Codex

Add via CLI:

```bash
codex mcp add vyg --url https://api.vyg.app/mcp
codex mcp login vyg
```

Or copy [`configs/codex-config.toml`](configs/codex-config.toml) into `~/.codex/config.toml`:

```toml
[mcp_servers.vyg]
url = "https://api.vyg.app/mcp"
```

For new account onboarding in Codex:

```bash
codex mcp add vyg-start --url https://api.vyg.app/mcp/start
```

### Grok

In Grok's connectors or remote MCP settings, add a Streamable HTTP server pointing to `https://api.vyg.app/mcp` (or `https://api.vyg.app/mcp/start` for new account setup). Complete the browser OAuth 2.1 sign-in flow when prompted.

### Cline (VS Code)

See [`llms-install.md`](llms-install.md) for one-click Cline setup, or add this block to `cline_mcp_settings.json`:

```json
{
  "mcpServers": {
    "vyg": {
      "type": "streamableHttp",
      "url": "https://api.vyg.app/mcp",
      "disabled": false
    }
  }
}
```

---

## Try Online via Glama MCP Inspector

Inspect VYG's remote connector metadata and endpoint health on [Glama (`ai.vyg/mcp`)](https://glama.ai/mcp/connectors/ai.vyg/mcp):

- Browse the server's tool definitions, transport metadata, and quality score on the [VYG Glama connector page](https://glama.ai/mcp/connectors/ai.vyg/mcp).
- Test the server online directly in your browser using [Glama MCP Inspector](https://glama.ai/mcp/inspector).

---

## Capabilities and Human-Handled Conversations

VYG MCP exposes 144 customer operations (organized across 50 OAuth account tools + 5 public signup tools) spanning 8 domains:

1. **Website Pixel, REST API, Webhooks & Customer Data Warehouse (Profiles):** Register your site for the VYG Web Pixel (`vyg.js`), create signed custom webhook data sources and event definitions, ingest server-side REST API batches (`POST https://cdp.vyg.app/cdp/events`), and query unified customer profiles, B2B companies, saved segments, and purchase propensity aggregates.
2. **6-Model Multi-Touch Attribution, Meta CAPI & Analytics:** Compare revenue credit across First-Click, Last-Click, Last Non-Direct, Linear, 7-Day Time-Decay, and 40/20/40 Position-Based attribution over 1d/7d/14d/30d windows (`get_attribution`), inspect website traffic breakdowns, manage Cockpit funnels and milestones, and verify deduplicated server-side Meta CAPI readiness.
3. **Email:** Configure sending domains and DNS deliverability records (SPF, DKIM, DMARC, BIMI, warm-up caps), draft and visually preview email templates, host images, and schedule email broadcasts behind brand-admin confirmation gates.
4. **Workflows and Campaigns:** Inspect live brand composer options, draft, update, duplicate, and control event-driven multi-channel Workflows, scheduled SMS campaigns, message variants, and store discount rules.
5. **SMS and Sign-Up Forms:** Audit and publish compliant SMS, WhatsApp, and Telegram sign-up forms, inspect embed health and opt-in conversion metrics, and run consent-attested subscriber imports.
6. **Human Conversations (Read-Only):** VYG Conversations is operated by trained human agents (real people, never AI, bots, or chatbots). Over MCP, conversation tools are strictly read-only so your assistant can review shopper themes, message timelines, and checkout purchase likelihood while trained human agents write every customer reply.
7. **Stack Audit and Migrations:** Scan your registered storefront for platforms, forms, and tags, inspect connected integrations, and run non-destructive Klaviyo dry-run audits and imports.
8. **Account, Billing, Onboarding, and Help:** Manage workspace setup, discover live docs and tools, or generate Stripe Checkout links for prepaid sending credits so payment card details never enter chat.

Browse the full capability catalog at [https://www.vyg.ai/mcp/tools](https://www.vyg.ai/mcp/tools).

---

## Authentication: OAuth 2.1 + PKCE + DCR + CIMD

`https://api.vyg.app/mcp` implements the MCP authorization specification with zero passwords or static API keys pasted into chat:

- **OAuth 2.1 Authorization Code + PKCE (`S256`)**
- **Dynamic Client Registration (DCR):** `https://vyg.app/api/auth/mcp/register`
- **Client ID Metadata Documents (CIMD):** `client_id_metadata_document_supported: true`
- **RFC 9728 Protected Resource Metadata:** [`https://api.vyg.app/.well-known/oauth-protected-resource`](https://api.vyg.app/.well-known/oauth-protected-resource)
- **RFC 8414 Authorization Server Metadata:** [`https://vyg.app/.well-known/oauth-authorization-server`](https://vyg.app/.well-known/oauth-authorization-server)
- **SEP-2127 Server Card:** [`https://www.vyg.ai/.well-known/mcp/server-card.json`](https://www.vyg.ai/.well-known/mcp/server-card.json)
- **Authorization Endpoint:** `https://vyg.app/auth/mcp/authorize`
- **Token Endpoint:** `https://vyg.app/api/auth/mcp/token`

### OAuth Scopes (33 Granular Permissions)

| Domain | Scopes |
|---|---|
| Brand & Account | `brand:read`, `brand:write`, `keys:manage` |
| Calendar | `calendar:read`, `calendar:write` |
| Campaigns & Discounts | `campaigns:read`, `campaigns:write`, `discounts:write` |
| Customer Data Warehouse & Commerce | `cdp:read`, `commerce:read`, `customers:read`, `events:read` |
| Contacts & Segments | `contacts:read`, `contacts:read-phone`, `contacts:write`, `segments:read`, `segments:write` |
| Human Conversations | `conversations:read`, `conversations:write`, `conversations:pause` |
| Insights & Analytics | `insights:read`, `insights:write`, `stats:read` |
| Integrations, Providers & Webhooks | `integrations:read`, `integrations:write`, `providers:read`, `providers:write`, `webhooks:manage` |
| MCP Core | `mcp:read`, `mcp:tools`, `mcp:write` |
| Sign-Up Forms | `signup_forms:read`, `signup_forms:write` |

Live RFC 9728 metadata at `https://api.vyg.app/.well-known/oauth-protected-resource` additionally advertises `mcp:grant` for delegated OAuth scope grants (34 total entries).

### Write Safety and Confirmation Gates

Every exposed tool declares explicit MCP annotations (`title`, `readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`). State-changing operations require matching OAuth write scopes, enforce brand-admin permissions on live sends, and require explicit confirmation parameters before publishing sign-up forms, activating campaigns, sending email broadcasts, importing opted-in contacts, or triggering billing actions.

---

## Category Guides, Free Tools & 2026 Pricing Benchmark

- **Core Channel & Automation Guides:** [Email Marketing](https://www.vyg.ai/email-marketing) | [SMS Marketing](https://www.vyg.ai/sms-marketing) | [SMS for Ecommerce](https://www.vyg.ai/sms-for-ecommerce) | [SMS for Business](https://www.vyg.ai/sms-for-business) | [Marketing Automation](https://www.vyg.ai/marketing-automation) | [Abandoned Cart Recovery](https://www.vyg.ai/abandoned-cart-recovery) | [Transactional Email](https://www.vyg.ai/transactional-email) | [Transactional SMS](https://www.vyg.ai/transactional-sms)
- **Free Interactive Calculators:** [Email & SMS ROI Calculator](https://www.vyg.ai/tools/email-and-sms-roi-calculator) | [SMS Character & Cost Counter](https://www.vyg.ai/tools/sms-character-and-cost-counter) | [SMS Compliance & Quiet Hours Checker](https://www.vyg.ai/tools/sms-compliance-and-quiet-hours-checker)
- **Copy-and-Paste Template Libraries:** [SMS Marketing Templates](https://www.vyg.ai/templates/sms-marketing) | [Email Marketing Templates](https://www.vyg.ai/templates/email-marketing)
- **Open 2026 Pricing Benchmark:** [2026 Email & SMS Pricing Index (14 Platforms x 6 List Sizes)](https://www.vyg.ai/research/2026-email-and-sms-pricing-index)

---

## Repository Contents

- `.claude-plugin/plugin.json`: Claude Plugin Directory manifest (`vyg@1.2.0`, MIT)
- `.claude-plugin/icon.png`: 512x512 VYG plugin icon
- `assets/icon-400.png`: 400x400 square PNG icon for IDE marketplace submissions (Cline)
- `.mcp.json`: Bundled remote Streamable HTTP MCP definition (`https://api.vyg.app/mcp`)
- `skills/`: Five Claude plugin skills (`vyg-attribution-and-website-setup`, `vyg-email-migration`, `vyg-stack-audit`, `vyg-workflow-builder`, `vyg-migration-planner`)
- `server.json`: Official MCP Registry manifest (`ai.vyg/mcp@1.2.0`, schema `2025-12-11`)
- `llms-install.md`: Agent-readable one-click installation instructions (Cline, Claude Code, Cursor, Codex, Windsurf)
- `configs/claude-desktop.json`: Claude Desktop stdio bridge config via `mcp-remote`
- `configs/cursor-mcp.json`: Cursor Streamable HTTP config
- `configs/windsurf-mcp.json`: Windsurf Streamable HTTP config
- `configs/claude-code.sh`: Claude Code CLI registration script
- `configs/codex-config.toml`: OpenAI Codex `config.toml` entry
- `LICENSE`: MIT License

## Links and Support

- Standalone `@vyg/events` SDK (MIT, Dual ESM + CJS): [https://github.com/voyagemobile/vyg-events](https://github.com/voyagemobile/vyg-events)
- Standalone `@vyg/pixel` Browser & TS SDK (MIT, GPC-Aware): [https://github.com/voyagemobile/vyg-pixel](https://github.com/voyagemobile/vyg-pixel)
- VYG Starters (MIT Node/TypeScript Templates & Benchmarks): [https://github.com/voyagemobile/vyg-starters](https://github.com/voyagemobile/vyg-starters)
- VYG MCP Hub & 23 Playbooks: [https://www.vyg.ai/mcp](https://www.vyg.ai/mcp) | [https://www.vyg.ai/mcp/use-cases](https://www.vyg.ai/mcp/use-cases)
- 6-Model Attribution & Stack Calculator: [https://www.vyg.ai/attribution](https://www.vyg.ai/attribution) | [https://www.vyg.ai/tools/stack-consolidation-calculator](https://www.vyg.ai/tools/stack-consolidation-calculator)
- Buyer Guides: [Best Marketing MCP Servers](https://www.vyg.ai/compare/best-marketing-mcp-servers) | [Best Resend Alternatives](https://www.vyg.ai/compare/best-resend-alternatives) | [Best Loops Alternatives](https://www.vyg.ai/compare/best-loops-alternatives) | [Best Klaviyo Alternatives](https://www.vyg.ai/compare/best-klaviyo-alternatives) | [All Comparisons](https://www.vyg.ai/compare)
- Connect Guide (human & assistant readable): [https://www.vyg.ai/connect](https://www.vyg.ai/connect)
- Documentation: [https://docs.vyg.ai/ai](https://docs.vyg.ai/ai)
- Privacy Policy: [https://www.vyg.ai/privacy](https://www.vyg.ai/privacy)
- Terms of Service: [https://www.vyg.ai/terms](https://www.vyg.ai/terms)
- Security: [https://www.vyg.ai/security](https://www.vyg.ai/security)
- Contact & Support: `service@vyg.ai` ([https://www.vyg.ai/connect](https://www.vyg.ai/connect))
