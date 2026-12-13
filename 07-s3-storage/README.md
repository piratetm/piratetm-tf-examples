# 07 — S3 object storage

A bucket on the first available platform storage and two access keys: `readwrite` for the application and `read` for
a reader. A bucket has one key per permission level; issuing a new key of a level replaces the old one.

```shell
terraform apply
export AWS_ACCESS_KEY_ID=$(terraform output -raw app_access_key_id)
export AWS_SECRET_ACCESS_KEY=$(terraform output -raw app_secret_access_key)
aws --endpoint-url "$(terraform output -raw endpoint)" s3 ls "s3://example-terraform-assets"
```

The bucket is billed by the GB stored. `terraform destroy` refuses to delete a bucket that still holds objects unless
`force_destroy = true` is set (and applied) first. This bucket can also hold the Terraform state of other
configurations: see `environments/bootstrap`.
