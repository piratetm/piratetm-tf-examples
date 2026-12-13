# 03 — Public addresses and DNS

A server with two public IPv4 addresses of different countries and a DNS zone on the platform name servers with `A`,
`CNAME` and `TXT` records.

* The first address comes with the server (`public_ip_country`); the second is a `piratetm_vps_public_ip`, so it can
  be added or removed later without touching the server.
* After the first apply, point the domain's delegation at the name servers of the `name_servers` output.
* A domain kept in your own Cloudflare account works the same way: connect the account with `piratetm_dns_account` and
  look its zone up with the `piratetm_dns_zone` data source instead of creating one.

See `piratetm_public_ip_countries` for the countries a location can lend addresses of.
