# PolicyGuard — PostgreSQL & Supabase RLS Static Auditor

> **Independent Tool Disclaimer:** PolicyGuard is an independent static RLS and security auditor compatible with PostgreSQL and Supabase schemas, published by **PolicyGuard Tools**. It is **not affiliated with, sponsored by, or endorsed by Supabase, Inc.**
>
> **No Security Guarantee Disclaimer:** Automated static pre-check and test scaffolding only — does **not** guarantee security compliance or replace manual security review or penetration testing.

**Install Free:** [VS Code Marketplace (`policyguard-tools.policyguard-rls-auditor`)](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor)
**Full Pre-Ship Checklist:** [IberiaTools Hub — RLS Checklist](https://iberiatools-hub.iberiatools.workers.dev/supabase-rls-security-checklist)
**Optional Pro Toolkit (one-time EUR license):** [Get PolicyGuard Pro (€19 Solo / €49 Agency)](https://iberiatoolbox.gumroad.com/l/gqaec)

This repository contains the public documentation, privacy policy, license, and educational before/after SQL examples for **PolicyGuard**.

---

## Why PolicyGuard?

PolicyGuard inspects your local `supabase/migrations`, `src/`, and `.env*` files directly inside **Visual Studio Code**, **Cursor**, **Windsurf**, and **VSCodium** to catch Row Level Security gaps, `auth.uid()` pitfalls, and `service_role` / `sb_secret_` key leaks before you ship.

- **100% Local Static Analysis:** Zero source-code uploads, zero telemetry, zero tracking. See [PRIVACY.md](./PRIVACY.md).
- **Free Rules (`PG001`–`PG008`):** Work completely offline with zero network calls.
- **Examples included:** [`examples/vulnerable_rls.sql`](./examples/vulnerable_rls.sql) vs. [`examples/secure_rls.sql`](./examples/secure_rls.sql).

---

## Free vs. Pro Comparison

| Feature | PolicyGuard (Free) | PolicyGuard Pro (€19 Solo / €49 Agency) |
| :--- | :---: | :---: |
| Local static rules `PG001`–`PG008` (SQL migrations, `.env*`, `src/`) | Included | Included |
| VS Code / Cursor Problems panel diagnostics | Included | Included |
| Client `.from('table')` to RLS Coverage Matrix Webview | — | Included |
| 1-click multi-tenant `pgTAP` / SQL isolation test generator (`anon`, `user_a`) | — | Included |
| `(select auth.uid())` / `(select auth.jwt())` quick-fix rewrite | — | Included |
| Pre-Ship Security Evidence Report (Markdown & HTML Print-to-PDF) | — | Included |

*Pro features are unlocked with a one-time EUR Gumroad license key (no subscription): [Get PolicyGuard Pro →](https://iberiatoolbox.gumroad.com/l/gqaec). Verified via `POST https://api.gumroad.com/v2/licenses/verify` (`<=15s` timeout) and cached locally in `ExtensionContext.globalState` with a **48-hour offline grace period**. Refunded, disputed, or chargebacked purchases are deactivated automatically.*

---

## Built-In Free Static Rules (`PG001`–`PG008`)

| Rule ID | Target | What It Flags Locally |
| :--- | :--- | :--- |
| `PG001` | SQL migrations | `CREATE TABLE` missing `ENABLE ROW LEVEL SECURITY` (or explicit `DISABLE`) |
| `PG002` | SQL migrations | Optional strict warning for missing `FORCE ROW LEVEL SECURITY` |
| `PG003` | SQL migrations | Overly permissive `USING (true)` or `WITH CHECK (true)` policies |
| `PG004` | SQL migrations | `CREATE POLICY` missing `WITH CHECK` on `INSERT`, `UPDATE`, or `ALL` |
| `PG005` | SQL migrations | Unwrapped `auth.uid()` / `auth.jwt()` calls (recommends `(select ...)` initplan pattern) |
| `PG006` | SQL migrations | Info notice when RLS is enabled with 0 policies (deny-all default) |
| `PG007` | `.env*` & `src/` | Exposed `service_role` or `sb_secret_` secrets in public env vars or client TS/JS files |
| `PG008` | `src/` TS & JS | Client `.from('table')` calls targeting unprotected or permissive tables |

---

## Português (PT-BR) — Resumo

**PolicyGuard** é um auditor estático 100% local de Row Level Security (RLS) para PostgreSQL e Supabase no **VS Code**, **Cursor**, **Windsurf** e **VSCodium**. Grátis (`PG001`–`PG008`), zero upload de código e zero telemetria. [Instalar grátis](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor) · [Pro (€19/€49)](https://iberiatoolbox.gumroad.com/l/gqaec).

## Español (ES) — Resumen

**PolicyGuard** es un auditor estático 100% local de Row Level Security (RLS) para PostgreSQL y Supabase en **VS Code**, **Cursor**, **Windsurf** y **VSCodium**. Gratis (`PG001`–`PG008`), cero subida de código y cero telemetría. [Instalar gratis](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor) · [Pro (€19/€49)](https://iberiatoolbox.gumroad.com/l/gqaec).

---

Published by **PolicyGuard Tools** · [IberiaTools Hub](https://iberiatools-hub.iberiatools.workers.dev/).
