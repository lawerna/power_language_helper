-- Runs once, when the Postgres accessory starts with an empty data directory.
-- The primary database is created by POSTGRES_DB; these are for Solid Cache/Queue/Cable.
CREATE DATABASE power_language_helper_production_cache;
CREATE DATABASE power_language_helper_production_queue;
CREATE DATABASE power_language_helper_production_cable;
