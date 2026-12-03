-- JUMPSTAR GAMES | Security setup (revised)
-- MariaDB 10.4+ only. Run as an authorized root account.
-- Import jumpstar_games.sql first. Prefer a fresh server.
-- No DROP, password resets, or system-table modifications.
-- Existing users retain their passwords and existing extra grants.
-- Existing roles retain their admin mappings; IF NOT EXISTS does not repair them.
-- If an error occurs, stop and inspect it before continuing.
-- Demo passwords only. Keep this file private.

-- 1. Create roles
CREATE ROLE IF NOT EXISTS jsg_admin_role WITH ADMIN CURRENT_USER;
CREATE ROLE IF NOT EXISTS jsg_manager_role WITH ADMIN CURRENT_USER;
CREATE ROLE IF NOT EXISTS jsg_developer_role WITH ADMIN CURRENT_USER;
CREATE ROLE IF NOT EXISTS jsg_business_role WITH ADMIN CURRENT_USER;
CREATE ROLE IF NOT EXISTS jsg_finance_role WITH ADMIN CURRENT_USER;

-- 2. Create accounts
CREATE USER IF NOT EXISTS 'jsg_admin'@'localhost' IDENTIFIED BY 'JSGadmin@2026!';
CREATE USER IF NOT EXISTS 'jsg_manager'@'localhost' IDENTIFIED BY 'JSGmanager@2026!';
CREATE USER IF NOT EXISTS 'jsg_developer'@'localhost' IDENTIFIED BY 'JSGdev@2026!';
CREATE USER IF NOT EXISTS 'jsg_business'@'localhost' IDENTIFIED BY 'JSGbusiness@2026!';
CREATE USER IF NOT EXISTS 'jsg_finance'@'localhost' IDENTIFIED BY 'JSGfinance@2026!';

-- 3. Grant data privileges
GRANT SELECT, INSERT, UPDATE, DELETE ON jumpstar_games.* TO jsg_admin_role;
GRANT SELECT ON jumpstar_games.people TO jsg_manager_role;
GRANT SELECT ON jumpstar_games.roles TO jsg_manager_role;
GRANT SELECT ON jumpstar_games.clients TO jsg_manager_role;
GRANT SELECT, INSERT, UPDATE ON jumpstar_games.projects TO jsg_manager_role;
GRANT SELECT ON jumpstar_games.project_types TO jsg_manager_role;
GRANT SELECT, INSERT, UPDATE ON jumpstar_games.project_assignments TO jsg_manager_role;
GRANT SELECT ON jumpstar_games.roles TO jsg_developer_role;
GRANT SELECT ON jumpstar_games.project_types TO jsg_developer_role;
GRANT SELECT ON jumpstar_games.project_assignments TO jsg_developer_role;
GRANT SELECT (project_id, project_name, type_id, development_model, project_status, description, start_date, target_completion, closed_date) ON jumpstar_games.projects TO jsg_developer_role;
GRANT SELECT, INSERT, UPDATE ON jumpstar_games.clients TO jsg_business_role;
GRANT SELECT ON jumpstar_games.projects TO jsg_business_role;
GRANT SELECT ON jumpstar_games.project_types TO jsg_business_role;
GRANT SELECT ON jumpstar_games.clients TO jsg_finance_role;
GRANT SELECT ON jumpstar_games.projects TO jsg_finance_role;
GRANT SELECT ON jumpstar_games.project_types TO jsg_finance_role;
GRANT SELECT ON jumpstar_games.financial_categories TO jsg_finance_role;
GRANT SELECT, INSERT, UPDATE ON jumpstar_games.financial_transactions TO jsg_finance_role;

-- 4. Assign roles
GRANT jsg_admin_role TO 'jsg_admin'@'localhost';
GRANT jsg_manager_role TO 'jsg_manager'@'localhost';
GRANT jsg_developer_role TO 'jsg_developer'@'localhost';
GRANT jsg_business_role TO 'jsg_business'@'localhost';
GRANT jsg_finance_role TO 'jsg_finance'@'localhost';

-- 5. Activate default roles
SET DEFAULT ROLE jsg_admin_role FOR 'jsg_admin'@'localhost';
SET DEFAULT ROLE jsg_manager_role FOR 'jsg_manager'@'localhost';
SET DEFAULT ROLE jsg_developer_role FOR 'jsg_developer'@'localhost';
SET DEFAULT ROLE jsg_business_role FOR 'jsg_business'@'localhost';
SET DEFAULT ROLE jsg_finance_role FOR 'jsg_finance'@'localhost';

-- 6. Verify accounts and role mappings
SELECT User, Host, is_role, default_role FROM mysql.user WHERE User LIKE 'jsg%' ORDER BY User;
SELECT User, Role, Admin_option FROM mysql.roles_mapping WHERE User LIKE 'jsg%';
SHOW GRANTS FOR jsg_admin_role;
SHOW GRANTS FOR jsg_manager_role;
SHOW GRANTS FOR jsg_developer_role;
SHOW GRANTS FOR jsg_business_role;
SHOW GRANTS FOR jsg_finance_role;
SHOW GRANTS FOR 'jsg_admin'@'localhost';
SHOW GRANTS FOR 'jsg_manager'@'localhost';
SHOW GRANTS FOR 'jsg_developer'@'localhost';
SHOW GRANTS FOR 'jsg_business'@'localhost';
SHOW GRANTS FOR 'jsg_finance'@'localhost';
