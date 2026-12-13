variable "name" {
  description = "Project name, e.g. the environment: dev, staging, prod."
  type        = string
}

variable "description" {
  description = "Project description."
  type        = string
  default     = ""
}

variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the project works in."
  type        = string
}

variable "city" {
  description = "City of the location, when the country has several."
  type        = string
  default     = null
}

variable "ssh_public_keys" {
  description = "Public SSH keys servers are made with, by name."
  type        = map(string)
}

variable "admin_cidrs" {
  description = "Addresses allowed to administer the servers (SSH)."
  type        = list(string)
}
