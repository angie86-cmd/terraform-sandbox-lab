# Store the development State in the S3-compatible LocalStack backend.
terraform {
  # Configure an S3 backend for remote State storage.
  backend "s3" {
    # Use the bucket recreated at the beginning of this session.
    bucket = "velptec-terraform-state"

    # Give the development environment its own independent State key.
    key = "chapter-04/dev/web-environment/terraform.tfstate"

    # Use the same region configured for the AWS provider.
    region = "eu-central-1"

    # Enable native S3 State locking.
    use_lockfile = true

    # Request server-side encryption for the State object.
    encrypt = true

    # Redirect S3 backend requests to LocalStack.
    endpoints = {
      # Use the local S3-compatible API endpoint.
      s3 = "http://localhost:4566"
    }

    # Use path-style bucket addressing required by the local emulator.
    use_path_style = true

    # Accept the dummy LocalStack credentials.
    skip_credentials_validation = true

    # Avoid attempting to access the AWS metadata service.
    skip_metadata_api_check = true

    # Avoid validating the simulated AWS region.
    skip_region_validation = true

    # Avoid requesting a real AWS account ID.
    skip_requesting_account_id = true

    # Improve compatibility with LocalStack's S3 implementation.
    skip_s3_checksum = true
  }
}