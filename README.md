# user-service

Microservice owning **`user_schema`** on shared PostgreSQL.

Liquibase migrations live in this repo (GitHub source of truth).

## Structure

```
db/changelog/
├── db.changelog-master.yaml
└── changes/
liquibase.properties
k8s/
├── migration-job.yaml
└── deployment.yaml
.github/workflows/
└── validate-migrations.yml
```

## Local Liquibase

```bash
liquibase --defaults-file=liquibase.properties update
```

## CI

- PR/push runs `validate-migrations.yml` against ephemeral PostgreSQL

## Shared DB pattern

- Database: shared PostgreSQL (`enterprise_db` / `mydb`)
- Schema: `user_schema`
- Tracking: `user_schema.databasechangelog`

## Owner

https://github.com/naveenkumar-rhythmx/user-service
