#!/bin/bash
pg_ctl -D "$PGDATA" start -w -l /dev/null
psql -c "CREATE DATABASE $KC_PG_DATABASE;"
psql -c "CREATE USER $KC_PG_USERNAME WITH PASSWORD '$KC_PG_PASSWORD';"
psql -c "GRANT ALL PRIVILEGES ON DATABASE $KC_PG_DATABASE TO $KC_PG_USERNAME;"
psql -d "$KC_PG_DATABASE" -c "CREATE SCHEMA IF NOT EXISTS $KC_PG_SCHEMA;"
psql -d "$KC_PG_DATABASE" -c "GRANT ALL ON SCHEMA $KC_PG_SCHEMA TO $KC_PG_USERNAME;"

#sed -ri -e 's/(host all all 0.0.0.0\/0 )(trust)/\1md5/' "$PGDATA"/pg_hba.conf

pg_ctl stop -w

# psql "postgres://$PG_DB_ADMIN:$PG_DB_PASSWORD@$PG_HOST/$PG_DB?sslmode=disable"  <<-EOSQL
#     create database ${KC_PG_DATABASE};
#     create user $KC_PG_USERNAME with password $KC_PG_PASSWORD;
#     grant all privileges on database $KC_PG_DATABASE to $KC_PG_USERNAME;
#     create schema if not exists $KC_PG_SCHEMA;
#     grant all on schema $KC_PG_SCHEMA to $KC_PG_USERNAME;
# EOSQL

  
