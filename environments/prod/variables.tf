variable "country" {
  description = "Country of the location of the environment."
  type        = string
}

variable "ssh_public_keys" {
  description = "Public SSH keys of the servers, by name."
  type        = map(string)
}

variable "admin_cidrs" {
  description = "Addresses allowed to administer the servers."
  type        = list(string)
}

variable "domain" {
  description = "Domain of the environment's host names."
  type        = string
}
