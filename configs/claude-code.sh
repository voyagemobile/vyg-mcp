#!/usr/bin/env bash
set -euo pipefail

# Connect an existing VYG account (Streamable HTTP + OAuth 2.1):
claude mcp add --transport http vyg https://api.vyg.app/mcp

# New to VYG? Connect the unauthenticated onboarding server to create an account in two messages:
# claude mcp add --transport http vyg-start https://api.vyg.app/mcp/start
