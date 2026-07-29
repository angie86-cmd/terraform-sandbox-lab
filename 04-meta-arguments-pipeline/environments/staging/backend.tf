# Store the staging State in the S3-compatible LocalStack backend.
terraform {
  # Configure an S3 backend for remote State storage.
  backend "s3" {
    # Use the shared bucket created for the Terraform laboratories.
    bucket = "velptec-terraform-state"

    # Give staging an independent State key.
    key = "chapter-04/staging/web-environment/terraform.tfstate"

    # Use the same simulated AWS region as the provider.
    region = "eu-central-1"

    # Enable State locking.
    use_lockfile = true

    # Request encryption for the State object.
    encrypt = true

    # Redirect backend requests to the local S3-compatible service.
    endpoints = {
      # Use the LocalStack S3 endpoint.
      s3 = "http://localhost:4566"
    }

    # Use path-style addressing for LocalStack compatibility.
    use_path_style = true

    # Accept the dummy LocalStack credentials.
    skip_credentials_validation = true

    # Avoid requests to the AWS metadata service.
    skip_metadata_api_check = true

    # Avoid validating the simulated region.
    skip_region_validation = true

    # Avoid requesting a real AWS account ID.
    skip_requesting_account_id = true

    # Improve compatibility with the local S3 implementation.
    skip_s3_checksum = true
  }
}