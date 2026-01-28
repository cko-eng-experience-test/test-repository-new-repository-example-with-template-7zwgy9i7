terraform {
  backend "s3" {}

  required_version = ">= 1.8.0"

  required_providers {
    spacelift = {
      source = "spacelift.io/spacelift-io/spacelift"
    }
  }
}

provider "spacelift" {
  alias = "cko-core-platform"
}
