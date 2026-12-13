variable "project_id" {
  description = "Project of the cluster."
  type        = string
}

variable "name" {
  description = "Cluster name."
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

variable "control_plane_nodes" {
  description = "Control plane nodes: 1, 3 or 5."
  type        = number
  default     = 1
}

variable "pools" {
  description = "Worker pools by name."
  type = map(object({
    min_cpu    = number
    min_ram_mb = number
    count      = number
    labels     = optional(map(string))
    taints     = optional(list(string))
    cpu_share  = optional(number)
  }))
}
