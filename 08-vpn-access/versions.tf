terraform {
  required_version = ">= 1.5.0"

  required_providers {
    piratetm = {
      source  = "piratetm/piratetm"
      version = "~> 0.1"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

# The API token is read from the PIRATETM_TOKEN environment variable.
provider "piratetm" {}
