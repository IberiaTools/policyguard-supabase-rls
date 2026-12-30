# Privacy Policy — PolicyGuard & PolicyGuard Pro

**Publisher:** PolicyGuard Tools
**Effective Date:** 2026-12-30

PolicyGuard is designed as a privacy-first, local-only static security auditor for PostgreSQL and Supabase workspaces.

## 1. 100% Local Static Analysis
All file inspection and code generation run strictly locally inside your IDE:
- Static diagnostics (`PG001`–`PG008`) read only local workspace files (`supabase/migrations`, `src/`, `.env*`, `.sql`, `.ts`, `.js`).
- Pro features (Client-to-RLS Coverage Matrix webview, `pgTAP`/SQL multi-tenant test generation, `(select auth.uid())` quick-fix rewrites, and Markdown/HTML Pre-Ship Evidence Reports) execute entirely on your local machine.

## 2. Zero Source-Code Uploads
PolicyGuard **never** uploads, transmits, logs, or stores your source code, SQL migrations, table names, environment variables, secrets, or file paths to any external server.

## 3. Zero Telemetry, Analytics, or Tracking
PolicyGuard contains:
- **Zero** usage analytics or telemetry SDKs
- **Zero** crash-reporting endpoints
- **Zero** cookies, advertising identifiers, or behavioral tracking

## 4. Optional Gumroad License Key Verification (Pro Only)
- **Free Tier:** Makes **zero** outbound network requests.
- **Pro Tier:** Outbound network access occurs **only** when you activate or re-verify a PolicyGuard Pro license key.
  - Endpoint: `POST https://api.gumroad.com/v2/licenses/verify` (HTTPS, timeout `<= 15 seconds`).
  - Data transmitted: Only your entered Gumroad license key and the public Gumroad `product_id`.
  - Validation logic: Checks `data.success && !data.purchase.refunded && !data.purchase.disputed && !data.purchase.chargebacked`.
  - Local cache & offline grace period: Verification status is stored locally in VS Code's `ExtensionContext.globalState`, providing a **48-hour offline grace period** between online checks.
  - Gumroad acts as Merchant of Record for Pro purchases; payment and billing records are governed by Gumroad's privacy policy.

## 5. Data Control & Removal
You can remove all locally stored extension state and license cache by uninstalling PolicyGuard from your IDE.

## 6. Disclaimers
- **Independent Tool Disclaimer:** PolicyGuard is an independent static RLS & security auditor compatible with PostgreSQL and Supabase schemas, published by PolicyGuard Tools. Not affiliated with or endorsed by Supabase, Inc.
- **No Security Guarantee Disclaimer:** Automated static pre-check and test scaffolding only — does not guarantee security compliance or replace manual security review or penetration testing.
