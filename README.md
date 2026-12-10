# VYG MCP

Connect Claude, ChatGPT, Claude Code, Cursor, Windsurf, Codex, Grok, or any Streamable HTTP MCP client to [VYG](https://www.vyg.ai).

VYG MCP lets your assistant audit your marketing stack, query your customer data warehouse, manage email and SMS campaigns, draft multi-channel Workflows (in beta), and inspect read-only insights from human-handled VYG Conversations directly from chat.

- **Registry ID:** `ai.vyg/mcp`
- **Account MCP Endpoint:** `https://api.vyg.app/mcp` (Streamable HTTP, OAuth 2.1)
- **Public Onboarding Endpoint:** `https://api.vyg.app/mcp/start` (Streamable HTTP, no authentication required for new account signup)
- **MCP Hub:** [https://www.vyg.ai/mcp](https://www.vyg.ai/mcp)
- **Connect Guide:** [https://www.vyg.ai/connect](https://www.vyg.ai/connect)
- **API & AI Documentation:** [https://docs.vyg.ai/ai](https://docs.vyg.ai/ai)
- **Privacy Policy:** [https://www.vyg.ai/privacy](https://www.vyg.ai/privacy)

---

## Which Endpoint Should You Use?

| Scenario | Endpoint | Auth |
|---|---|---|
| Existing VYG account | `https://api.vyg.app/mcp` | OAuth 2.1 (browser sign-in, no API keys in chat) |
| New VYG user (sign up in chat) | `https://api.vyg.app/mcp/start` | None (verifies your work email with a 6-digit code, then hands off to `https://api.vyg.app/mcp`) |

---

## Quickstart by Client

### Claude (claude.ai and Claude Desktop)

**Native Remote Connector (recommended):**

1. Open **Settings -> Connectors**.
2. Select **Add custom connector**.
3. Enter name `VYG` and URL `https://api.vyg.app/mcp` (or `VYG Start` with `https://api.vyg.app/mcp/start` to sign up from chat).
4. Save, complete browser OAuth sign-in, and enable the connector in your conversation.

**Local JSON Bridge (`claude_desktop_config.json`):**

If your desktop environment requires a local stdio bridge, copy [`configs/claude-desktop.json`](configs/claude-desktop.json) into your Claude Desktop config:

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

1. Open **Settings -> Connectors** (enable Developer Mode if prompted for custom remote MCP servers).
2. Add a new connector named `VYG` with URL `https://api.vyg.app/mcp` (or `https://api.vyg.app/mcp/start` for new account signup with authentication disabled).
3. Save, finish the browser OAuth approval flow, and enable the VYG connector in chat.

### Claude Plugin (MCP Connector + 3 Built-In Skills)

This repository also ships as a validated Claude Plugin (`.claude-plugin/plugin.json`, `.mcp.json`, and `skills/`) bundling the remote `vyg` MCP connector (`https://api.vyg.app/mcp`) with three marketing-stack skills:

- **`vyg-stack-audit`:** Read-only audit of your customer data warehouse, email deliverability, SMS, sign-up forms, workflows, and human-agent conversation insights.
- **`vyg-workflow-builder`:** Draft-first builder for event-driven email, SMS, and trained human-agent conversation workflows, email templates, broadcasts, sign-up forms, and discounts with strict pre-send preview and confirmation gates.
- **`vyg-migration-planner`:** End-to-end migration planner mapping HubSpot, Klaviyo, n8n, Attentive, or Postscript setups into VYG Profiles, Flows, Email, SMS, and human-agent Conversations.

Install in Claude Code:

```bash
/plugin install vyg --marketplace voyagemobile/vyg-mcp
```

Or test directly from a local clone:

```bash
claude --plugin-dir .
```

### Claude Code

Run [`configs/claude-code.sh`](configs/claude-code.sh) or paste the command directly:

```bash
# Existing VYG account (OAuth 2.1)
claude mcp add --transport http vyg https://api.vyg.app/mcp

# New VYG signup (no auth required)
claude mcp add --transport http vyg-start https://api.vyg.app/mcp/start
```

Then run `/mcp` inside Claude Code to verify the connection and complete browser OAuth sign-in.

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

Add [`configs/windsurf-mcp.json`](configs/windsurf-mcp.json) to `~/.codeium/windsurf/mcp_config.json` (macOS/Linux) or `%USERPROFILE%\.codeium\windsurf\mcp_config.json` (Windows), then click **Refresh** in Cascade's MCP menu:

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

In Grok's connectors or remote MCP tools settings, add a Streamable HTTP server pointing to `https://api.vyg.app/mcp` (or `https://api.vyg.app/mcp/start` for new account setup). When prompted, complete the browser OAuth 2.1 sign-in flow.

---

## Capabilities and Human-Handled Conversations

VYG MCP exposes 55 live tools (50 OAuth account tools + 5 public signup tools) and 144 composite actions across 8 domains:

1. **Profiles and Customer Data Warehouse:** Query unified customer profiles, B2B companies, saved segments, purchase propensity aggregates, and consent-attested email contact imports.
2. **Email:** Configure sending domains and DNS deliverability records, draft and preview email templates, host images, and schedule email broadcasts behind brand-admin confirmation gates.
3. **Workflows and Campaigns:** Inspect, draft, update, duplicate, and control event-driven Workflows (in beta), scheduled SMS campaigns, message variants, and store discount rules.
4. **SMS and Channels:** Audit and publish compliant SMS, WhatsApp, and Telegram sign-up forms, inspect embed health and opt-in metrics, and manage subscriber imports.
5. **Human Conversations (Read-Only):** VYG Conversations is operated by trained human agents. Over MCP, conversation tools are strictly read-only so your assistant can review conversation themes, message timelines, and checkout purchase likelihood while trained human agents write every shopper reply.
6. **Integrations and Stack Audit:** Scan your registered storefront for platforms, forms, and tags, inspect connected integrations and custom webhook sources, register the VYG web pixel, and audit or migrate Klaviyo assets.
7. **Insights and Analytics:** Pull period-over-period performance metrics, custom reports, website traffic breakdowns, multi-touch attribution, conversion funnels, and lifecycle milestones.
8. **Account, Billing, Onboarding, and Help:** Manage workspace setup, discover live docs and tools, or generate Stripe Checkout links for prepaid sending credits so payment card details never enter chat.

Browse the live capability catalog at [https://www.vyg.ai/mcp/tools](https://www.vyg.ai/mcp/tools).

---

## Authentication: OAuth 2.1 + PKCE + DCR + CIMD

`https://api.vyg.app/mcp` implements the current MCP authorization specification with zero passwords or static API keys pasted into chat:

- **OAuth 2.1 Authorization Code + PKCE (`S256`)**
- **Dynamic Client Registration (DCR):** `https://vyg.app/api/auth/mcp/register`
- **Client ID Metadata Documents (CIMD):** `client_id_metadata_document_supported: true`
- **RFC 9728 Protected Resource Metadata:** [`https://api.vyg.app/.well-known/oauth-protected-resource`](https://api.vyg.app/.well-known/oauth-protected-resource)
- **RFC 8414 Authorization Server Metadata:** [`https://vyg.app/.well-known/oauth-authorization-server`](https://vyg.app/.well-known/oauth-authorization-server)
- **SEP-2127 Server Card:** [`https://www.vyg.ai/.well-known/mcp/server-card.json`](https://www.vyg.ai/.well-known/mcp/server-card.json)
- **Authorization Endpoint:** `https://vyg.app/auth/mcp/authorize`
- **Token Endpoint:** `https://vyg.app/api/auth/mcp/token`

### OAuth Scopes (31 Granular Permissions)

VYG advertises 31 scoped permissions so clients can request least-privilege access:

| Domain | Scopes |
|---|---|
| Brand & Account | `brand:read`, `brand:write`, `keys:manage` |
| Campaigns & Discounts | `campaigns:read`, `campaigns:write`, `discounts:write` |
| Customer Data Warehouse & Commerce | `cdp:read`, `commerce:read`, `customers:read`, `events:read` |
| Contacts & Segments | `contacts:read`, `contacts:read-phone`, `contacts:write`, `segments:read`, `segments:write` |
| Human Conversations | `conversations:read`, `conversations:write`, `conversations:pause` |
| Insights & Analytics | `insights:read`, `insights:write`, `stats:read` |
| Integrations, Providers & Webhooks | `integrations:read`, `integrations:write`, `providers:read`, `providers:write`, `webhooks:manage` |
| MCP Core | `mcp:read`, `mcp:tools`, `mcp:write` |
| Sign-Up Forms | `signup_forms:read`, `signup_forms:write` |

### Write Safety & Confirmation Gates

Every exposed tool declares explicit MCP annotations (`title`, `readOnlyHint`, `destructiveHint`). State-changing operations require matching OAuth write scopes, enforce brand-admin permissions on live sends, and require explicit confirmation parameters before publishing sign-up forms, activating campaigns, sending email broadcasts, or triggering billing actions.

---

## Repository Contents

- `.claude-plugin/plugin.json`: Claude Plugin Directory manifest (`vyg@1.0.0`, MIT)
- `.claude-plugin/icon.png`: 512x512 VYG plugin icon
- `.mcp.json`: Bundled remote Streamable HTTP MCP definition (`https://api.vyg.app/mcp`)
- `skills/`: Three Claude plugin skills (`vyg-stack-audit`, `vyg-workflow-builder`, `vyg-migration-planner`)
- `server.json`: Official MCP Registry manifest (`ai.vyg/mcp`, schema `2025-12-11`)
- `configs/claude-desktop.json`: Claude Desktop stdio bridge config via `mcp-remote`
- `configs/cursor-mcp.json`: Cursor Streamable HTTP config
- `configs/windsurf-mcp.json`: Windsurf Streamable HTTP config
- `configs/claude-code.sh`: Claude Code CLI registration script
- `configs/codex-config.toml`: OpenAI Codex `config.toml` entry
- `LICENSE`: MIT License

## Links and Support

- VYG MCP Hub: [https://www.vyg.ai/mcp](https://www.vyg.ai/mcp)
- Connect Guide (human & assistant readable): [https://www.vyg.ai/connect](https://www.vyg.ai/connect)
- Documentation: [https://docs.vyg.ai/ai](https://docs.vyg.ai/ai)
- Privacy Policy: [https://www.vyg.ai/privacy](https://www.vyg.ai/privacy)
- Contact & Support: `service@vyg.ai` ([https://www.vyg.ai/connect](https://www.vyg.ai/connect))
