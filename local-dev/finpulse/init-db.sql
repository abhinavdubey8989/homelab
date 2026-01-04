-- Create application user
CREATE USER finpulse_backend_rw_user WITH PASSWORD 'finpulse_backend_pass';

-- Create application database
CREATE DATABASE finpulse_db OWNER finpulse_backend_rw_user;

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE finpulse_db TO finpulse_backend_rw_user;

-- Security hardening: restrict application user privileges
-- NOSUPERUSER   -> cannot bypass permission checks or access all databases
-- NOCREATEDB    -> cannot create or drop databases
-- NOCREATEROLE  -> cannot create or modify roles/users (prevents privilege escalation)
-- This follows the Principle of Least Privilege for application accounts
ALTER USER finpulse_backend_rw_user NOSUPERUSER NOCREATEDB NOCREATEROLE;


