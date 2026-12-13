terraform {
  required_version = ">= 1.5.0"

  required_providers {
    piratetm = {
      source  = "piratetm/piratetm"
      version = "~> 0.1"
    }
  }

  # The bootstrap keeps its own small state locally: it only makes the bucket
  # the other environments keep theirs in. Commit nothing of it but the code.
}

provider "piratetm" {}
