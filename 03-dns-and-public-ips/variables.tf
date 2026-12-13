variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "domain" {
  description = "Domain whose zone is hosted on the platform DNS."
  type        = string
  default     = "example.com"
}

variable "extra_ip_country" {
  description = "Country of the second public address of the server."
  type        = string
  default     = "DE"
}
