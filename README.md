# PolicyGuard — PostgreSQL & Supabase RLS Static Auditor

> **Independent Tool Disclaimer:** PolicyGuard is an independent static RLS and security auditor compatible with PostgreSQL and Supabase schemas, published by **PolicyGuard Tools**. It is **not affiliated with, sponsored by, or endorsed by Supabase, Inc.**
>
> **No Security Guarantee Disclaimer:** Automated static pre-check and test scaffolding only — does **not** guarantee security compliance or replace manual security review or penetration testing.

**PolicyGuard** inspects your local `supabase/migrations`, `src/`, and `.env*` files directly inside **Visual Studio Code**, **Cursor**, **Windsurf**, and **VSCodium** to catch Row Level Security gaps, `auth.uid()` pitfalls, and `service_role` / `sb_secret_` key leaks before you ship.

- **100% Local Static Analysis:** Zero source-code uploads, zero telemetry, zero tracking. See [PRIVACY.md](./PRIVACY.md).
- **Available on:** VS Code Marketplace & Open VSX Registry.
- **Languages:** English (primary) | [Português (PT-BR)](#português-pt-br--resumo) | [Español (ES)](#español-es--resumen)

**Install Free:** [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor) · **Examples:** [`examples/vulnerable_rls.sql`](./examples/vulnerable_rls.sql) vs [`examples/secure_rls.sql`](./examples/secure_rls.sql)

## Quick Visual Preview

| Local Diagnostics (`PG001`–`PG008`, Free) | Pro Coverage Matrix & `pgTAP` Generator |
| :---: | :---: |
| ![PolicyGuard Local Diagnostics](./assets/preview-diagnostics.svg) | ![PolicyGuard Pro Coverage Matrix and pgTAP](./assets/preview-pro-matrix.svg) |

| Edition | What You Get | Price |
| :--- | :--- | :--- |
| **Free** | Offline `PG001`–`PG008` checks in VS Code, Cursor, Windsurf & VSCodium | **€0 forever** |
| **Pro Solo** | Coverage Matrix, `pgTAP` generator, `(select auth.uid())` quick-fixes, Evidence Report | **€19 one-time** |
| **Pro Agency** | Multi-client team license for agencies shipping production Supabase/Postgres apps | **€49 one-time** |

[Install Free on VS Code Marketplace →](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor) · [Upgrade to Pro (€19 / €49) →](https://iberiatoolbox.gumroad.com/l/gqaec) · [Full RLS Checklist →](https://iberiatools-hub.iberiatools.workers.dev/supabase-rls-security-checklist)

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

**PolicyGuard** é um auditor estático 100% local de Row Level Security (RLS) para esquemas PostgreSQL e Supabase no **VS Code**, **Cursor**, **Windsurf** e **VSCodium**.

- **Grátis (`PG001`–`PG008`):** Diagnósticos locais em migrações `.sql`, arquivos `.env*` e código `src/` (tabelas sem RLS, `USING (true)`, falta de `WITH CHECK`, `auth.uid()` sem `(select ...)`, vazamento de `service_role` / `sb_secret_` e `.from('table')` sem proteção).
- **PolicyGuard Pro (€19 Solo / €49 Agency, pagamento único via [Gumroad](https://iberiatoolbox.gumroad.com/l/gqaec)):** Matriz de Cobertura `.from('table')` vs. RLS, gerador de testes `pgTAP`/SQL, quick-fix `(select auth.uid())` e Relatório de Evidências Pre-Ship, com cache local e **48h offline**.
- **Privacidade:** Zero envio de código-fonte e zero telemetria. Veja [PRIVACY.md](./PRIVACY.md).
- **Avisos Legais:** Ferramenta independente publicada por **PolicyGuard Tools**, sem afiliação ou endosso da Supabase, Inc. Não garante conformidade de segurança nem substitui revisão manual ou testes de penetração.

---

## Español (ES) — Resumen

**PolicyGuard** es un auditor estático 100% local de Row Level Security (RLS) para esquemas PostgreSQL y Supabase en **VS Code**, **Cursor**, **Windsurf** y **VSCodium**.

- **Gratis (`PG001`–`PG008`):** Diagnósticos locales en migraciones `.sql`, archivos `.env*` y código `src/` (tablas sin RLS, `USING (true)`, falta de `WITH CHECK`, `auth.uid()` sin `(select ...)`, exposición de `service_role` / `sb_secret_` y consultas `.from('table')` desprotegidas).
- **PolicyGuard Pro (€19 Solo / €49 Agency, pago único vía [Gumroad](https://iberiatoolbox.gumroad.com/l/gqaec)):** Matriz de Cobertura `.from('table')` vs. RLS, generador de pruebas `pgTAP`/SQL, quick-fix `(select auth.uid())` e Informe de Evidencia Pre-Ship, con caché local y **48h sin conexión**.
- **Privacidad:** Cero subida de código fuente y cero telemetría. Consulta [PRIVACY.md](./PRIVACY.md).
- **Avisos Legales:** Herramienta independiente publicada por **PolicyGuard Tools**, sin afiliación ni respaldo de Supabase, Inc. No garantiza el cumplimiento de seguridad ni sustituye auditoría manual o pentesting.

---

Published by **PolicyGuard Tools** · [IberiaTools Hub](https://iberiatools-hub.iberiatools.workers.dev/) · [Install Free](https://marketplace.visualstudio.com/items?itemName=policyguard-tools.policyguard-rls-auditor).
