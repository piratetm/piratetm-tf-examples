variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "ssh_public_key_path" {
  description = "Path of the public SSH key the servers are made with."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "admin_cidrs" {
  description = "Addresses allowed to reach the servers over SSH."
  type        = list(string)
  default     = ["203.0.113.0/24"]
}
