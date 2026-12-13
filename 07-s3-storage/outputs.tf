output "endpoint" {
  value = piratetm_s3_bucket.assets.endpoint
}

output "region" {
  value = piratetm_s3_bucket.assets.region
}

output "app_access_key_id" {
  value = piratetm_s3_bucket_key.app.access_key_id
}

output "app_secret_access_key" {
  value     = piratetm_s3_bucket_key.app.secret_access_key
  sensitive = true
}
