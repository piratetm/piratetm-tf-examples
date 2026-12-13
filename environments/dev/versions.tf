terraform {
  required_version = ">= 1.5.0"

  required_providers {
    piratetm = {
      source  = "piratetm/piratetm"
      version = "~> 0.1"
    }
  }

  # State lives in an S3 bucket of the platform: run environments/bootstrap
  # first, then `terraform init -backend-config=backend.hcl`.
  backend "s3" {}
}

# The API token is read from PIRATETM_TOKEN. Every resource of the
# environment names the environment's project, so one token serves them all.
provider "piratetm" {}
