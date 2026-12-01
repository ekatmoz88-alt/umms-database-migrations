# Demonstration Database Migrations

Public example of PostgreSQL schema migration practices using Flyway.

## Project structure

- db/migrations — illustrative schema migrations and constraints.
- db/tests/synthetic_reference_data_test.sql — synthetic reference-data validation.
- scripts — CI and migration verification helpers.

## Migration strategy

- Versioned migrations create tables and constraints in a controlled order.
- Repeatable migrations maintain demonstration reference data.
- Database credentials are supplied through protected environment variables and must not be committed.

## Requirements

- PostgreSQL 16
- Flyway 10
- Bash
- PostgreSQL client (psql)

## Public-data policy

This branch contains only synthetic examples. It must not contain real names, birth dates, addresses, document numbers, MRZ strings, government-unit names, operator logins, IP addresses or production identifiers.

The original integration-test fixture was removed from this public branch because it contained non-synthetic person and document records. The remaining migration files describe a generic relational model and should be reviewed again before publication.

## Verification status

A successful SQL fixture run does not by itself establish that the complete Flyway pipeline or application integration has passed.
