# Install VYG MCP Server

VYG is a hosted remote Streamable HTTP MCP server (`ai.vyg/mcp`) that connects websites, stores, and APIs into a unified customer data warehouse (Profiles), 6-model multi-touch attribution, Meta CAPI, email, SMS, workflows, and trained human-agent conversations over OAuth 2.1.

No local package build, Docker container, or static API key is required.

## Cline (`cline_mcp_settings.json`)

Add the hosted remote VYG MCP server to Cline's `cline_mcp_settings.json`:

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

### Authentication Flow

1. On first tool call, `https://api.vyg.app/mcp` returns RFC 9728 OAuth 2.1 discovery metadata (`https://api.vyg.app/.well-known/oauth-protected-resource` and `https://vyg.app/.well-known/oauth-authorization-server`) supporting PKCE (`S256`), Dynamic Client Registration (DCR), and Client ID Metadata Documents (CIMD).
2. Complete OAuth 2.1 sign-in in your browser on `https://vyg.app` and choose the brand workspace to connect.
3. Never ask the user to paste passwords, API keys, or credit card numbers into chat.

### New VYG Users (No Account Yet)

If the user does not have a VYG account yet, they can either:

1. Create a free workspace in one step at `https://www.vyg.ai/signup/assistant`, or
2. Connect the unauthenticated onboarding endpoint `https://api.vyg.app/mcp/start` (Streamable HTTP, no auth required) to create a workspace using a 6-digit emailed verification code, then connect `https://api.vyg.app/mcp`:

```json
{
  "mcpServers": {
    "vyg-start": {
      "type": "streamableHttp",
      "url": "https://api.vyg.app/mcp/start",
      "disabled": false
    }
  }
}
```

## Other MCP Clients

- **Claude Code:** `claude mcp add --transport http vyg https://api.vyg.app/mcp`
- **Cursor (`.cursor/mcp.json`):** `{ "mcpServers": { "vyg": { "url": "https://api.vyg.app/mcp" } } }`
- **Windsurf (`mcp_config.json`):** `{ "mcpServers": { "vyg": { "serverUrl": "https://api.vyg.app/mcp" } } }`
- **Codex:** `codex mcp add vyg --url https://api.vyg.app/mcp` then `codex mcp login vyg`

## Verification Prompt

Once connected, verify the session with a read-only call:

> "Check my VYG brand profile, connected data sources, and remaining setup steps."

## Starter Templates & Architecture Guides

- **MIT Node.js & TypeScript Starters (`vyg-starters`):** `https://github.com/voyagemobile/vyg-starters`
- **6-Model Multi-Touch Attribution:** `https://www.vyg.ai/attribution`
- **15-Tool Stack Savings Calculator:** `https://www.vyg.ai/tools/stack-consolidation-calculator`
- **Best Marketing MCP Servers:** `https://www.vyg.ai/compare/best-marketing-mcp-servers`
- **Best Resend Alternatives:** `https://www.vyg.ai/compare/best-resend-alternatives`
- **Best Loops Alternatives:** `https://www.vyg.ai/compare/best-loops-alternatives`
- **Best Klaviyo Alternatives:** `https://www.vyg.ai/compare/best-klaviyo-alternatives`

Support: `service@vyg.ai` | Docs: `https://docs.vyg.ai/ai` | Privacy: `https://www.vyg.ai/privacy` | Terms: `https://www.vyg.ai/terms`
