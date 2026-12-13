variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "servers" {
  description = "How many web servers run behind the load balancer."
  type        = number
  default     = 3
}

variable "domain" {
  description = "Zone of the project the site is published in."
  type        = string
  default     = "example.com"
}
