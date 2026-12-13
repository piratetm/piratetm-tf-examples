output "bucket" {
  value = piratetm_s3_bucket.state.name
}

output "endpoint" {
  value = piratetm_s3_bucket.state.endpoint
}

output "access_key_id" {
  value = piratetm_s3_bucket_key.terraform.access_key_id
}

output "secret_access_key" {
  value     = piratetm_s3_bucket_key.terraform.secret_access_key
  sensitive = true
}
