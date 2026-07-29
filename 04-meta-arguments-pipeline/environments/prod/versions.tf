# Define the Terraform CLI and provider requirements for this Root Module.
terraform {
  # Require a Terraform version that supports the features used in this laboratory.
  required_version = ">= 1.5"

  # Declare every provider required by this Root Module and its Child Modules.
  required_providers {
    # Configure the official HashiCorp AWS provider.
    aws = {
      # Download the provider from the HashiCorp Registry.
      source = "hashicorp/aws"

      # Accept compatible releases from the AWS provider 5.x series.
      version = "~> 5.0"
    }
  }
}
