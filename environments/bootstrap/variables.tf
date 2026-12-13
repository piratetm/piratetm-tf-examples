variable "bucket_name" {
  description = "Name of the state bucket (global per storage: make it unique)."
  type        = string
  default     = "example-terraform-state"
}
