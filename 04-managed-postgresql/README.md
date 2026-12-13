# 04 — Managed PostgreSQL

A PostgreSQL cluster with a primary and two replicas (synchronous replication, PgBouncer and HAProxy endpoints) and an
application server in the project's private network. The application gets its connection string through cloud-init.

* `piratetm_database_credentials` reads the accounts of the cluster. Every read is written to the cluster's journal,
  and the password ends up in the state: keep the state in an encrypted backend (see `environments/`).
* Scale the cluster by changing `db_nodes`, move it to a bigger tariff with `db_tariff`: both happen in place.
* Other engines (MySQL, MariaDB, Redis, Valkey, Kafka, RabbitMQ, ClickHouse, OpenSearch, MongoDB…) use the same resource
  with another `engine`.

```shell
terraform apply -var db_nodes=1   # a single node for a test
```

Creating the cluster takes 10–20 minutes.
