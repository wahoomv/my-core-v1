-- docker/postgres/init.sql
-- This script runs once when the PostgreSQL container is first created.
-- Add any extensions or initial setup here.

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";
