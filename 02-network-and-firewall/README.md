# 02 — Private network and firewalls

Two servers on a private network of their own:

* `web-1` has a public address and takes HTTP and HTTPS from anyone;
* `db-1` has no public address and takes PostgreSQL from the web server only;
* SSH reaches both only from the addresses of an access list (`admin_cidrs`).

Things worth noticing:

* the access list is a separate resource: change `admin_cidrs` and every rule using the list follows;
* a server joins a firewall group only after its rules exist (`depends_on`), because a server's firewall drops whatever
  no rule allows;
* the database rule refers to the web server's private address, so it follows the server if it is replaced.

```shell
terraform apply -var 'admin_cidrs=["198.51.100.7/32"]'
```
