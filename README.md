# GCP Centralized Cloud SQL Architecture

A centralized PostgreSQL database architecture on Google Cloud Platform — consolidating multiple application projects onto a single shared Cloud SQL instance with private-only access and least-privilege isolation per application.

---

## Architecture Overview

```
InvoiceFlow (Cloud Run)  ──┐
TrackMate   (Cloud Run)  ──┤── Private Service Connect ──► Cloud SQL PostgreSQL 15
EduPortal   (Cloud Run)  ──┤                                (private IP only)
ScheduleIQ  (Cloud Run)  ──┘                                no public IP
```

Each app connects via the **Cloud SQL Auth Proxy** over **Private Service Connect**.
No database traffic ever touches the public internet.

---

## Projects

| Project | Role |
|---|---|
| `core-db-host` | Host project — owns Cloud SQL instance and VPC |
| `app-invoiceflow` | Service project — InvoiceFlow on Cloud Run |
| `app-trackmate` | Service project — TrackMate on Cloud Run |
| `app-eduportal` | Service project — EduPortal on Cloud Run |
| `app-scheduleiq` | Service project — ScheduleIQ on Cloud Run |

---

## Database Isolation

| Database | User | Access Scope |
|---|---|---|
| `invoiceflow_db` | `invoiceflow_user` | InvoiceFlow only |
| `trackmate_db` | `trackmate_user` | TrackMate only |
| `eduportal_db` | `eduportal_user` | EduPortal only |
| `scheduleiq_db` | `scheduleiq_user` | ScheduleIQ only |

Cross-database access is explicitly revoked. See [`sql/isolation.sql`](sql/isolation.sql).

---

## Setup

### Prerequisites
- [gcloud CLI](https://cloud.google.com/sdk/docs/install) installed and authenticated
- 5 GCP projects created with billing enabled
- Update project IDs in each script before running

### Run in order

```bash
bash scripts/01_enable_apis.sh
bash scripts/02_private_services_access.sh
bash scripts/03_create_cloudsql.sh
bash scripts/04_create_databases.sh
bash scripts/05_create_users.sh
bash scripts/06_deploy_apps.sh
```

Then connect to the instance and run:
```bash
psql -f sql/isolation.sql
```

---

## Security

- Public IP: **DISABLED** on Cloud SQL instance
- All connections via **Private Service Connect** (private IP only)
- Each app uses a **dedicated GCP service account** with `roles/cloudsql.client`
- Each DB user scoped to a **single database** via REVOKE/GRANT
- Auth Proxy handles **TLS and IAM authentication** automatically

---

## Cost Optimisation

- **1 Cloud SQL instance** instead of 4 separate instances
- **Cloud Run** scales to zero when idle — no charges during inactivity
- `db-f1-micro` tier for PoC — upgrade to `db-g1-small` or higher for production

---

## Skills Demonstrated

`Cloud Architecture` · `GCP Networking` · `PostgreSQL` · `Cloud SQL` ·
`Private Service Connect` · `Cloud Run` · `IAM` · `Security Design` · `Cost Optimisation`

---

## Diagram

See [`diagrams/architecture.puml`](diagrams/architecture.puml) — open with any PlantUML renderer or paste into [plantuml.com](https://www.plantuml.com/plantuml/uml/).
