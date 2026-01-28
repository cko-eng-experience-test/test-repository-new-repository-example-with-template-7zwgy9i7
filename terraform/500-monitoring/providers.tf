terraform {
  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5"
    }
  }
}

provider "aws" {
  region = "eu-west-1"

  default_tags {
    tags = module.aws_default_tags.aws
  }
}

module "aws_default_tags" {
  source  = "github.com/cko-core-terraform/terraform-aws-tags.git?ref=3.3.0"
  service = "iac-template-${terraform.workspace}"
  env     = terraform.workspace
  product = "template-product"
  team    = "template-team"
  pci     = "template-pci"
  repo    = "template-repo"
}