# Configure the AWS provider for the local LocalStack simulation.
# No requests from this lab should be sent to a real AWS account.
provider "aws" {
  # LocalStack accepts dummy credentials.
  # These values are not real AWS credentials.
  access_key = "test"
  secret_key = "test"

  # The AWS provider requires a region even when using LocalStack.
  region = "eu-central-1"

  # Skip the validation processes that would otherwise contact AWS.
  skip_credentials_validation = true

  # Do not query the EC2 metadata service for credentials.
  skip_metadata_api_check = true

  # Do not validate the selected region against real AWS.
  skip_region_validation = true

  # Do not request the AWS account ID.
  skip_requesting_account_id = true

  # Use path-style addresses for the LocalStack S3 simulation.
  # This will become relevant when we configure the remote backend.
  s3_use_path_style = true

  # Replace real AWS service endpoints with the LocalStack endpoint.
  endpoints {
    # VPC and subnet operations use the simulated EC2 API.
    ec2 = "http://localhost:4566"

    # S3 will later store the remote Terraform State.
    s3 = "http://localhost:4566"
  }
}