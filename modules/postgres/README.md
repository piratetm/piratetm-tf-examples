# Module `postgres`

A managed PostgreSQL cluster with one database owned by a role of the same name. With `nodes = 3` it runs a primary and
two replicas with synchronous replication.

The `url` and `password` outputs are sensitive: they come from `piratetm_database_credentials` (every read is written to
the cluster's journal) and end up in the state.
