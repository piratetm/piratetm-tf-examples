variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "db_tariff" {
  description = "Name of the database tariff (see the piratetm_tariffs data source with service = \"databases\")."
  type        = string
  default     = null
}

variable "db_nodes" {
  description = "Nodes of the cluster: 1, or 3 for a primary with two replicas."
  type        = number
  default     = 3
}
