variable "project_id" {
  description = "Project of the cluster."
  type        = string
}

variable "name" {
  description = "Cluster name (3–32 lowercase letters, digits and -)."
  type        = string
}

variable "location" {
  description = "Location id."
  type        = string
}

variable "network_id" {
  description = "Private network of the nodes."
  type        = string
}

variable "tariff_name" {
  description = "Name of the database tariff; null — the cheapest one."
  type        = string
  default     = null
}

variable "nodes" {
  description = "Nodes: 1 (no failover) or 3 (a primary and two replicas)."
  type        = number
  default     = 1
}

variable "version_number" {
  description = "PostgreSQL version; null — the catalog's default."
  type        = string
  default     = null
}

variable "database" {
  description = "Database (and its owner role) made with the cluster."
  type        = string
  default     = "app"
}

variable "parameters" {
  description = "PostgreSQL settings."
  type        = map(string)
  default     = {}
}
