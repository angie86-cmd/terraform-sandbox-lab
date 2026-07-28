# The terraform block defines requirements for the Terraform CLI
# and for the provider plugins used by this root module.
terraform {
  # Require Terraform 1.0 or newer.
  # Our installed Terraform 1.15.8 satisfies this constraint.
  required_version = ">= 1.0"

  # Declare the provider plugins required by this configuration.
  required_providers {
    # "aws" is the local name used for the provider in this module.
    aws = {
      # Download the official AWS provider published by HashiCorp.
      source = "hashicorp/aws"

      # Allow compatible releases in the AWS provider 5.x series.
      # This excludes a future breaking 6.x release.
      version = "~> 5.0"
    }
  }
}