-- isolation.sql
-- Least-privilege database access scoping
-- Run as postgres superuser after creating all databases and users
-- Each user is locked to their own database only

-- ── InvoiceFlow ──
REVOKE ALL ON DATABASE invoiceflow_db FROM PUBLIC;
GRANT ALL PRIVILEGES ON DATABASE invoiceflow_db TO invoiceflow_user;

-- ── TrackMate ──
REVOKE ALL ON DATABASE trackmate_db FROM PUBLIC;
GRANT ALL PRIVILEGES ON DATABASE trackmate_db TO trackmate_user;

-- ── EduPortal ──
REVOKE ALL ON DATABASE eduportal_db FROM PUBLIC;
GRANT ALL PRIVILEGES ON DATABASE eduportal_db TO eduportal_user;

-- ── ScheduleIQ ──
REVOKE ALL ON DATABASE scheduleiq_db FROM PUBLIC;
GRANT ALL PRIVILEGES ON DATABASE scheduleiq_db TO scheduleiq_user;

-- Verify: each user should only connect to their own database.
-- Attempting invoiceflow_user on trackmate_db should return:
-- ERROR: permission denied for database trackmate_db
