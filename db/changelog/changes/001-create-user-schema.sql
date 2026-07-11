-- user-service: owns user_schema
CREATE SCHEMA IF NOT EXISTS user_schema;
GRANT ALL ON SCHEMA user_schema TO appuser;
ALTER DEFAULT PRIVILEGES IN SCHEMA user_schema GRANT ALL ON TABLES TO appuser;
