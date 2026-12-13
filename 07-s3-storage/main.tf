# An S3 bucket on the platform object storage with one key that may read and
# write and one that may only read.

data "piratetm_s3_storages" "all" {}

locals {
  storage = [for s in data.piratetm_s3_storages.all.storages : s if s.available][0]
}

resource "piratetm_s3_bucket" "assets" {
  storage_id = local.storage.id
  name       = var.bucket_name
}

resource "piratetm_s3_bucket_key" "app" {
  storage_id = piratetm_s3_bucket.assets.storage_id
  bucket     = piratetm_s3_bucket.assets.name
  permission = "readwrite"
}

resource "piratetm_s3_bucket_key" "reader" {
  storage_id = piratetm_s3_bucket.assets.storage_id
  bucket     = piratetm_s3_bucket.assets.name
  permission = "read"
}
