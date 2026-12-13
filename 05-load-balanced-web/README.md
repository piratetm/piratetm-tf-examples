# 05 — Load-balanced web servers

`servers` web servers (no public addresses, half a CPU guaranteed each) behind a two-node managed load balancer:

* the load balancer terminates HTTPS with a certificate it gets from Let's Encrypt and renews itself, and redirects
  plain HTTP;
* `manage_dns = true` publishes the host names in the project's DNS zone of `domain`, pointing at the load balancer's
  nodes (the zone must be in the project: see example 03);
* the upstream checks `/` on every server and sends traffic to the least busy one.

Scale out with `-var servers=5`: the new servers join the upstream in the same apply.
