variable "country" {
  description = "Country (ISO 3166 alpha-2) of the location the resources are made in."
  type        = string
  default     = "FR"
}

variable "control_plane_nodes" {
  description = "Control plane nodes: 1, 3 or 5."
  type        = number
  default     = 3
}

variable "workers" {
  description = "Worker nodes of the general pool."
  type        = number
  default     = 3
}
