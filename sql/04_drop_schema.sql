-- ============================================================
-- Research Lab Manager - Drop Schema Script
-- File: sql/04_drop_schema.sql
-- Purpose: Safely remove the entire database schema
-- ============================================================

-- Disable foreign key checks to avoid dependency issues
SET FOREIGN_KEY_CHECKS = 0;

-- Drop the database
DROP DATABASE IF EXISTS research_lab_manager;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Confirmation message
SELECT 'Database research_lab_manager dropped successfully.' AS Status;
