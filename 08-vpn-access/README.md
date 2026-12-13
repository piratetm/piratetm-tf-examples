# 08 — VPN access to the private network

A WireGuard server with two hubs and one configuration file per device in `configs/` (import it into the WireGuard
app, or `wg-quick up ./configs/alice-laptop.conf`). Devices reach the project's private network: servers without
public addresses, managed databases, the Kubernetes API.

* Each configuration holds the device's private key. The platform shows it once, so it lives only in the Terraform
  state and in the file: protect both.
* Removing a device from `devices` revokes it.
* `protocol = "amneziawg"` gives obfuscated WireGuard for networks that block VPNs.
