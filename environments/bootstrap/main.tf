# The bucket every environment keeps its Terraform state in, and the key
# Terraform uses to read and write it. It lives in the account's default
# project, apart from the environments it serves.

data "piratetm_s3_storages" "all" {}

locals {
  storage = [for s in data.piratetm_s3_storages.all.storages : s if s.available][0]
}

resource "piratetm_s3_bucket" "state" {
  storage_id = local.storage.id
  name       = var.bucket_name

  lifecycle {
    prevent_destroy = true
  }
}

resource "piratetm_s3_bucket_key" "terraform" {
  storage_id = piratetm_s3_bucket.state.storage_id
  bucket     = piratetm_s3_bucket.state.name
  permission = "readwrite"
}
