#!/bin/bash
psql -v ON_ERROR_STOP=1 --username "$KC_DB_ADMIN" -p "$KC_DB_ADMIN_PASSWORD" -d "$KC_DB"  <<-EOSQL
    create database ${KC_DB_URL_DATABASE};
    create user ${KC_DB_USERNAME} with password ${KC_DB_PASSWORD};
    grant all privileges on database ${KC_DB_URL_DATABASE} to ${KC_DB_USERNAME};
    create schema if not exists $KC_DB_SCHEMA;
    grant all on schema $KC_DB_SCHEMA to $KC_DB_USERNAME;
EOSQL

  