# Configure a remote S3-compatible backend for Terraform State.
# In this lab, S3 is simulated locally by LocalStack.
#
# The backend is independent from provider "aws":
# - the provider manages the VPC and subnet;
# - the backend stores Terraform's State.

terraform {
  backend "s3" {
    # Name of the S3 bucket that stores the remote State.
    # The bucket must exist before terraform init can configure this backend.
    bucket = "velptec-terraform-state"

    # Object path used to isolate the development network State.
    # Other environments could later use different keys.
    key = "dev/network/terraform.tfstate"

    # Region required by the S3 backend.
    region = "eu-central-1"

    # Enable native S3 State locking.
    # Terraform temporarily creates a .tflock object during operations
    # that can modify the State.
    use_lockfile = true

    # Request server-side encryption for the State object.
    encrypt = true

    # Redirect S3 backend requests to LocalStack instead of real AWS.
    endpoints = {
      s3 = "http://localhost:4566"
    }

    # Use URLs such as:
    # http://localhost:4566/<bucket>/<key>
    #
    # This is required because localhost:4566 does not use
    # S3 virtual-host-style addressing.
    use_path_style = true

    # Do not validate the dummy LocalStack credentials with real AWS.
    skip_credentials_validation = true

    # Do not contact the EC2 metadata service for credentials.
    skip_metadata_api_check = true

    # Do not validate the region against real AWS.
    skip_region_validation = true

    # Do not request a real AWS account ID.
    skip_requesting_account_id = true
  }
}