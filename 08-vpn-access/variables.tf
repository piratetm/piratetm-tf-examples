variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "devices" {
  description = "Devices that get a VPN configuration."
  type        = set(string)
  default     = ["alice-laptop", "bob-phone"]
}
