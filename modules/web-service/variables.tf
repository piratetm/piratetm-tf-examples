variable "project_id" {
  description = "Project of the service."
  type        = string
}

variable "name" {
  description = "Name of the service: prefixes the servers and the load balancer."
  type        = string
}

variable "location" {
  description = "Location id."
  type        = string
}

variable "network_id" {
  description = "Private network of the servers."
  type        = string
}

variable "servers" {
  description = "How many application servers run."
  type        = number
  default     = 2
}

variable "min_cpu" {
  description = "Least vCPUs of a server (the cheapest tariff that fits is used)."
  type        = number
  default     = 1
}

variable "min_ram_mb" {
  description = "Least memory of a server, MB."
  type        = number
  default     = 2048
}

variable "cpu_share" {
  description = "Guaranteed CPU share of the servers, 10–100 percent."
  type        = number
  default     = 100
}

variable "image_family" {
  description = "Operating system family of the servers."
  type        = string
  default     = "debian"
}

variable "ssh_key_ids" {
  description = "SSH keys of the servers."
  type        = list(string)
}

variable "admin_list_id" {
  description = "Access list allowed to reach the servers over SSH."
  type        = string
}

variable "app_port" {
  description = "Port the application listens on."
  type        = number
  default     = 80
}

variable "app_sources" {
  description = "Addresses allowed to reach app_port: the private networks the load balancer comes from."
  type        = list(string)
  default     = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16", "100.64.0.0/10"]
}

variable "health_check_path" {
  description = "Path the load balancer checks the servers on."
  type        = string
  default     = "/"
}

variable "user_data" {
  description = "cloud-init user data of the servers."
  type        = string
  default     = null
}

variable "hosts" {
  description = "Host names the service answers on."
  type        = list(string)
}

variable "manage_dns" {
  description = "Publish the host names in the project's DNS zones."
  type        = bool
  default     = false
}

variable "balancer_nodes" {
  description = "Nodes of the load balancer (each with its own public address)."
  type        = number
  default     = 1
}

variable "backups" {
  description = "Daily backups of the servers kept this many days (0 — none)."
  type        = number
  default     = 0
}
