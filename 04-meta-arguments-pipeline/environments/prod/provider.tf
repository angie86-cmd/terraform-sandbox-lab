# Configure the AWS provider to communicate with LocalStack instead of real AWS.
provider "aws" {
  # Use the AWS region selected for this learning laboratory.
  region = "eu-central-1"

  # Use a dummy access key accepted by LocalStack.
  access_key = "test"

  # Use a dummy secret key accepted by LocalStack.
  secret_key = "test"

  # Prevent the provider from validating the dummy credentials with real AWS.
  skip_credentials_validation = true

  # Prevent the provider from requesting the real AWS account ID.
  skip_requesting_account_id = true

  # Prevent metadata requests intended for AWS virtual machines.
  skip_metadata_api_check = true

  # Prevent validation of the simulated AWS region.
  skip_region_validation = true

  # Redirect EC2 API operations to the local LocalStack endpoint.
  endpoints {
    # VPCs, subnets, security groups, and instances use the EC2 API.
    ec2 = "http://localhost:4566"
  }
}
