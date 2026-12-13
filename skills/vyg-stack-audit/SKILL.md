---
name: vyg-stack-audit
description: Audit a company's existing customer data warehouse, email, SMS, sign-up forms, workflows, and trained human-agent conversations through VYG MCP (https://api.vyg.app/mcp) and output a rubric-scored optimization blueprint with every metric cited to its tool. Use when asked to audit a marketing stack, run a VYG brand health check, diagnose deliverability or retention leaks, or prioritize what to fix next in VYG.
---

# VYG Stack Audit

Run a read-only, evidence-cited audit of the connected VYG brand's full marketing stack over `https://api.vyg.app/mcp` and produce a prioritized optimization blueprint. This skill never mutates campaigns, templates, segments, forms, billing, or third-party integrations.

## Guardrails

- **Read-only only:** Call only tools with `readOnlyHint: true`. Never call `manage_*`, `send_email_template`, `import_*`, `create_discount`, `update_discount`, `klaviyo_import`, or `brand_profile_update` inside this skill.
- **Capability-first:** Call `list_tools` first so you only invoke tools available for the signed-in brand and granted OAuth scopes. Mark any unavailable tool or unconnected integration as `not measured` with the exact missing tool or integration. Never guess or backfill numbers.
- **Cite every number:** Attach the exact VYG MCP tool name (and action/window) to every figure in the report. Do not invent benchmarks or derive unverified metrics.
- **No PII in summary tables:** Keep customer names, raw emails, and raw phone numbers out of the audit summary. Report counts, rates, themes, and aggregated cohorts only.
- **VYG terminology rules:**
  - Always refer to VYG Profiles as a **customer data warehouse** (never "CDP" in executive prose).
  - Always describe **VYG Conversations** as handled by **trained human agents (real people)**, never AI, bots, or chatbots.
  - Never ask the user for passwords, API keys, or payment card numbers in chat.

## Step 1: Discover available tools and workspace scope

1. Call `list_tools` to see which tools and scopes are active on the current OAuth session.
2. Call `get_brand` and `setup` (action `status`) or `setup_status` to identify the brand name, registered website, business model, connected apps, and incomplete onboarding stages.
3. If the session is not authenticated to `https://api.vyg.app/mcp`, direct the user to finish OAuth sign-in on `https://vyg.app` (or sign up first via `https://www.vyg.ai/signup/assistant` or `https://www.vyg.ai/connect`) and stop before running audit queries.

## Step 2: Run the 6-pillar read-only audit

Execute only the tools confirmed in Step 1. Group reads into six pillars and skip any pillar whose tools are absent (recording `omitted: <tool> not available` instead):

| Pillar | VYG MCP tools and actions | What to extract |
|---|---|---|
| 1. Data Warehouse & Site Setup | `data_sources` (`list`, `get`), `site_scan` (registered brand domain only), `customers` (`fields`, `status`), `companies` (`list`, if B2B) | Active stores/apps, VYG Web Pixel health, 14-day event counts, missing core events, custom sources, and whether site tags/forms are detected. |
| 2. Customer Base, Segments & Propensity | `segments` (`list`), `customers` (`list` with `at_risk` / RFM filters if available), `cdp_insights_propensity` (`read`), `stats` (`get` for customer/LTV/RFM keys) | Total customer health, repeat rate, at-risk cohort size, active segments and 30-day trends, purchase propensity readiness. |
| 3. Attribution, Traffic & Funnel | `get_website_breakdown`, `get_attribution`, `stats` (`get`, `acquisition`, `milestones`, `milestone_trends`), `reports` (`list`) | Traffic sources, conversion funnel drop-offs, channel attribution panels, holdout readouts in `vyg_channels`, and Cockpit milestones. |
| 4. Email Program & Deliverability | `email_setup` (`domains`, `address`, `branding`, `deliverability`), `email_templates` (`list`), `email_broadcasts` (`list`), `stats` (`get` with `email.deliverability` and `email.scorecard`), plus `klaviyo` (`guide`, `read`) if Klaviyo is connected | Verified vs. unverified sending domains, SPF/DKIM/DMARC/BIMI alignment, warm-up caps, business postal address status, template inventory, broadcast cadence, and Klaviyo overlap if still active. |
| 5. SMS, Workflows & Sign-Up Forms | `campaigns` (`list`, `get`, `activity`, `variants`, `options`), `signup_forms` (`list`, `stats`, `embed_status`, `imports`) | Active vs. paused vs. draft flows, skip reasons in recent run activity, scheduled blast readiness, opt-in conversion rates, consent compliance checklist status, and available composer triggers/nodes. |
| 6. Human-Agent Conversations & Credits | `conversations` (`insights`, `find`), `credits` (`balance`, `history`) | Top recurring customer questions and checkout hesitations surfaced by trained human agents, and prepaid credit balance / auto-reload readiness. |

## Step 3: Build the Evidence Register

Before making any recommendation, output a compact three-column Evidence Register:

1. **Verified from VYG MCP:** Facts and metrics returned directly by tool calls, each citing `(tool, action, window)`.
2. **Not connected / Not measured:** Missing data sources, unverified sending domains, unavailable scopes, or metrics VYG does not store (such as unit margin or ad spend if no ad source is connected).
3. **Open questions for the team:** Items that need human context (for example, why a flow was paused, existing send-frequency policies, or active holdout tests).

No recommendation may rely on items in column 2 as proven fact.

## Step 4: Score and rank recommendations with an explicit rubric

Produce 3 to 7 concrete, brand-specific optimization recommendations. Score every recommendation on three criteria (0 to 2 each, max 6) and sort strictly by total score:

- **Evidence (0 to 2):** 2 if backed by a direct VYG MCP metric and count; 1 if backed by setup state or conversation themes only; 0 otherwise.
- **Expected Impact (0 to 2):** 2 if it fixes a broken revenue, capture, or deliverability bottleneck (such as missing domain verification, paused core recovery flow, or high-volume shopper objection); 1 if it improves efficiency or coverage; 0 if minor polish.
- **Build Readiness (0 to 2):** 2 if all required triggers, scopes, and channels are already active in VYG MCP; 1 if one setup step (such as DNS record or store connection) is needed first; 0 if blocked on an unconnected system.

State the exact rubric score (`Evidence X + Impact Y + Readiness Z = Total/6`) on every item. Never label an item "highest priority" or "biggest win" without its rubric score.

## Step 5: Deliver the Optimization Blueprint

Structure the final output in five clear sections:

1. **Executive Snapshot:** 5 to 8 bullet points summarizing current stack health across all six pillars, with every figure cited to its VYG MCP tool.
2. **Evidence Register:** Verified facts vs. gaps vs. open questions.
3. **Deliverability and Data Hygiene Blockers:** Any broken event ingestion, missing pixel registration, unverified email sending domain, missing DMARC/SPF alignment, or failing sign-up form compliance checks.
4. **Prioritized Optimization Blueprint (Rubric-Scored):** For each recommendation include:
   - Target pillar and rubric score (`X/6`)
   - Evidence from VYG MCP (exact tool citation)
   - Concrete action (draft workflow, email template, segment, sign-up form, or migration step)
   - Required VYG MCP tool or vyg.app action to execute
5. **Recommended Next Skill Handoff:**
   - To build paused draft workflows, email templates, broadcasts, or sign-up forms from approved recommendations, hand off to **`vyg-workflow-builder`**.
   - To consolidate HubSpot, Klaviyo, Attentive, Postscript, or a workflow automation tool into VYG, hand off to **`vyg-migration-planner`**.
