# T-Systems — IGA Platform

T-Systems Identity Governance and Administration (IGA) platform.

---

## The Company

**T-Systems** is a professional services firm with offices in three cities:

| Location | Departments |
|---|---|
| **Vienna** | Management, HR, some IT |
| **Graz** | Finance, Compliance, some IT |
| **Salzburg** | Engineering, some IT |

Three systems are managed by this IGA platform:

| System | Type | Description |
|---|---|---|
| HR System (`HR_SYSTEM`) | Source of truth | Employee master data, authoritative for identity lifecycle |
| Active Directory (`ACTIVE_DIRECTORY`) | Authentication | Corporate directory, group memberships, login accounts |
| Internal Portal (`INTERNAL_APP`) | Application | Internal web application with its own entitlement model |

---

## Role Structure

Roles fall into two categories:

- **Global roles** — no location restriction (e.g. `EMPLOYEE_BASE`, `VPN_ACCESS`, `HELPDESK_TICKET`)
- **Location-specific roles** — scoped to one office (e.g. `FINANCE_VIENNA`, `FINANCE_GRAZ`, `BUILDING_ACCESS_SALZBURG`)

The `location_id` column on the `roles` table is `NULL` for global roles.

---

## Getting Started

**Prerequisites:** Docker Desktop, Git, IDE.

```bash
git clone <your-repo-url>
cd iam-boot-camp
docker compose up -d
```

| Service | Address | Credentials |
|---|---|---|
| IGA Platform | http://localhost:8080 | — |
| Swagger API Docs | http://localhost:8080/swagger-ui/index.html | — |
| IGA Database | localhost:5432 | iga / iga / iga |
| HR Source System DB | localhost:5433 | target_hr / target_hr / target_hr |
| Active Directory (LDAP) | ldap://localhost:389 | cn=admin,dc=meridian,dc=ag / admin |

---

## Applying Code Changes

After editing Java source files, rebuild and restart the application container. The database, LDAP, and all other services keep running.

**Option 1 — manual rebuild (run after each change):**
```bash
docker compose up --build iga-app -d
```

**Option 2 — automatic rebuild on save (run once, watches for changes):**
```bash
docker compose watch
```

With `docker compose watch` running in a terminal, any save to `src/` or `pom.xml` automatically triggers a rebuild and restart of the application.

---

## Project Structure

```
src/main/java/com/meridian/iga/
├── controller/     REST API endpoints and UI controllers
├── service/        Business logic
├── repository/     Data access layer
├── model/          JPA entities
├── dto/            Request/response objects
├── connector/      Source system connectors
└── xml/            XML role definition parser

src/main/resources/
├── db/migration/   Flyway migrations (schema + seed data)
├── roles/          XML role definition files
├── templates/      Thymeleaf UI templates
└── application.yml Application configuration

docker/
├── target-hr-db/   HR source system schema (init.sql)
└── openldap/       LDAP directory seed (seed.ldif)
```

---

## Data Model

```
User ─── location_id ─── Location
  │
  ├── exit_date            (last working day)
  │
  └── UserRole ──── Role ─── location_id ─── Location
                      │
                      └── RoleEntitlement ── Entitlement ── value (AD group DN)

User ──── Account ───── Application

SodRule (role_id_a, role_id_b)   — role pairs that must not coexist
```

---

## UI Pages

| Page | URL |
|---|---|
| Dashboard | /ui/dashboard |
| User Management | /ui/users |
| Roles & Entitlements | /ui/roles |
| Access Requests | /ui/access-requests |
| System Health | /ui/system-health |
| Audit Log | /ui/audit-log |
| Advanced Reports | /ui/advanced-reports |
| System Configuration | /ui/system-config |
| Legacy Import Tool | /ui/legacy-import |

**System Health** connectivity checks reflect live Active Directory group memberships.
A RED status means the user is not a member of the required AD group for that service.

**Audit Log** — all system events are written to the `system_logs` database table for traceability.

---

## Branch Strategy

| Branch | Purpose |
|---|---|
| `main` | Stable baseline — do not commit directly |
| `test` | Your starting point — branch off from here |
| `qs` | Target for your pull request |

**Workflow:**
1. Checkout `test`
2. Create your own branch: `git checkout -b firstname-lastname`
3. Make your changes and commit
4. Open a pull request from your branch into `qs`
