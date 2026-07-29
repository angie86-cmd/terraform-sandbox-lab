# Declare the deployment environment passed to the Child Module.
variable "environment" {
  # Require a string.
  type = string

  # Document the purpose of this Root Module input.
  description = "Name of the deployment environment."

  # Restrict this Root Module to the development environment.
  validation {
    # Accept only the value dev in this directory.
    condition = var.environment == "dev"

    # Explain the directory-specific requirement.
    error_message = "The dev Root Module must use environment = \"dev\"."
  }
}

# Declare the VPC network range.
variable "vpc_cidr" {
  # Require a string containing an IPv4 CIDR.
  type = string

  # Describe the network input.
  description = "IPv4 CIDR block used by the development VPC."
}

# Declare the subnet network range.
variable "subnet_cidr" {
  # Require a string containing an IPv4 CIDR.
  type = string

  # Describe the subnet input.
  description = "IPv4 CIDR block used by the development subnet."
}

# Declare the simulated AMI identifier.
variable "ami_id" {
  # Require a string.
  type = string

  # Explain that this value is consumed by LocalStack.
  description = "Simulated AMI identifier used by LocalStack."
}

# Declare the compute instances using stable Map keys.
variable "instances" {
  # Use the instance name as the key and the instance type as the value.
  type = map(string)

  # Explain the Map structure.
  description = "Map of stable development instance names to instance types."
}

# Declare the ports used to generate dynamic ingress blocks.
variable "ingress_ports" {
  # Accept an ordered List of numbers from the environment configuration.
  type = list(number)

  # Explain the use of the values.
  description = "TCP ports exposed by the development security group."
}

# Declare tags owned by the Root Module.
variable "additional_tags" {
  # Require string keys and string values.
  type = map(string)

  # Explain that these tags complement the module's mandatory tags.
  description = "Additional development-specific resource tags."

  # Keep the variable optional.
  default = {}
}