# This directory is the root module for the development environment.
# It calls the reusable child module and provides dev-specific values.

module "network" {
  # Load the child module from a relative local directory.
  # From dev/, go one level up and then enter modules/network.
  source = "../modules/network"

  # Provide the CIDR block used by the development VPC.
  vpc_cidr = "10.0.0.0/16"

  # Provide the CIDR block used by the development subnet.
  subnet_cidr = "10.0.1.0/24"

  # Pass the environment name used for resource names and tags.
  environment = "dev"
}