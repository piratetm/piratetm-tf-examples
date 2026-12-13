variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "ssh_public_key_path" {
  description = "Path of the public SSH key the server is made with."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
