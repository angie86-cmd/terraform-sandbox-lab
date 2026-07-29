# Declare the environment passed to the reusable Child Module.
variable "environment" {
  # Require a string value.
  type = string

  # Document the purpose of this input.
  description = "Name of the deployment environment."

  # Restrict this Root Module to staging.
  validation {
    # Accept only the staging environment in this directory.
    condition = var.environment == "staging"

    # Explain the directory-specific requirement.
    error_message = "The staging Root Module must use environment = \"staging\"."
  }
}

# Declare the VPC network range.
variable "vpc_cidr" {
  # Require an IPv4 CIDR represented as a string.
  type = string

  # Describe the network input.
  description = "IPv4 CIDR block used by the staging VPC."
}

# Declare the subnet network range.
variable "subnet_cidr" {
  # Require an IPv4 CIDR represented as a string.
  type = string

  # Describe the subnet input.
  description = "IPv4 CIDR block used by the staging subnet."
}

# Declare the simulated machine image identifier.
variable "ami_id" {
  # Require a string value.
  type = string

  # Explain the purpose of this LocalStack value.
  description = "Simulated AMI identifier used by LocalStack."
}

# Declare compute instances using stable Map keys.
variable "instances" {
  # Use the instance name as the key and its type as the value.
  type = map(string)

  # Explain the structure of the Map.
  description = "Map of stable staging instance names to instance types."
}

# Declare the ports used to generate dynamic ingress blocks.
variable "ingress_ports" {
  # Accept a List of numeric TCP ports.
  type = list(number)

  # Explain how the values are consumed.
  description = "TCP ports exposed by the staging security group."
}

# Declare optional tags owned by this Root Module.
variable "additional_tags" {
  # Require string keys and values.
  type = map(string)

  # Describe the purpose of the Map.
  description = "Additional staging-specific resource tags."

  # Make this variable optional.
  default = {}
}