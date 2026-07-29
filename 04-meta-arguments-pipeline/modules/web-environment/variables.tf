# Declare the environment name used for resource names and tags.
variable "environment" {
  # Require a single string value.
  type = string

  # Explain the purpose of the input in Terraform documentation.
  description = "Deployment environment: dev, staging, or prod."

  # Restrict the accepted values to the environments used by this laboratory.
  validation {
    # Return true only when the supplied environment is supported.
    condition = contains(
      [
        "dev",
        "staging",
        "prod"
      ],
      var.environment
    )

    # Display this message when validation fails.
    error_message = "The environment must be dev, staging, or prod."
  }
}

# Declare the CIDR block used by the environment VPC.
variable "vpc_cidr" {
  # Require the CIDR value as a string.
  type = string

  # Describe the role of this network input.
  description = "IPv4 CIDR block assigned to the environment VPC."

  # Verify that the supplied value has valid CIDR syntax.
  validation {
    # cidrnetmask succeeds only when the input is a valid IPv4 CIDR.
    condition = can(cidrnetmask(var.vpc_cidr))

    # Display a clear message instead of a provider error.
    error_message = "The vpc_cidr value must be a valid IPv4 CIDR block."
  }
}

# Declare the CIDR block used by the public subnet.
variable "subnet_cidr" {
  # Require the CIDR value as a string.
  type = string

  # Describe the role of this subnet input.
  description = "IPv4 CIDR block assigned to the environment subnet."

  # Verify that the supplied value has valid CIDR syntax.
  validation {
    # cidrnetmask returns an error for malformed CIDR values.
    condition = can(cidrnetmask(var.subnet_cidr))

    # Explain the required format.
    error_message = "The subnet_cidr value must be a valid IPv4 CIDR block."
  }
}

# Declare the machine image used by every compute instance.
variable "ami_id" {
  # Require the AMI identifier as a string.
  type = string

  # Explain that LocalStack will receive a simulated AMI identifier.
  description = "AMI identifier used by the web instances."

  # Reject an empty AMI identifier.
  validation {
    # Remove whitespace and check that at least one character remains.
    condition = length(trimspace(var.ami_id)) > 0

    # Display a specific validation message.
    error_message = "The ami_id value must not be empty."
  }
}

# Declare the compute instances as a Map.
variable "instances" {
  # Use the instance name as the stable Map key.
  # Use the instance type as the corresponding Map value.
  type = map(string)

  # Describe the relationship between each Map key and value.
  description = "Map of stable instance names to AWS instance types."

  # Require the environment to contain at least one instance.
  validation {
    # Count the Map entries and reject an empty Map.
    condition = length(var.instances) > 0

    # Explain why an empty Map is not accepted in this laboratory.
    error_message = "The instances Map must contain at least one instance."
  }

  # Reject empty instance names or empty instance types.
  validation {
    # Validate every key-value pair in the Map.
    condition = alltrue([
      # Produce one Boolean result for every Map entry.
      for instance_name, instance_type in var.instances :
      length(trimspace(instance_name)) > 0 &&
      length(trimspace(instance_type)) > 0
    ])

    # Display a clear error when a key or value is empty.
    error_message = "Instance names and instance types must not be empty."
  }
}

# Declare the TCP ports that will become ingress rules.
variable "ingress_ports" {
  # Keep the external input as an ordered list of numbers.
  type = list(number)

  # Explain how the module consumes the ports.
  description = "TCP ports exposed by the web security group."

  # Provide the standard web ports as a default value.
  default = [
    80,
    443
  ]

  # Ensure that every port is inside the valid TCP port range.
  validation {
    # Evaluate the validation condition for every number in the list.
    condition = alltrue([
      # A TCP port must be between 1 and 65535.
      for port in var.ingress_ports :
      port >= 1 && port <= 65535
    ])

    # Display this message if any port is invalid.
    error_message = "Every ingress port must be between 1 and 65535."
  }
}

# Declare optional tags supplied by the calling Root Module.
variable "additional_tags" {
  # Require a Map whose keys and values are strings.
  type = map(string)

  # Explain that these tags extend the module's standard tags.
  description = "Additional tags applied to all resources."

  # Make the input optional by providing an empty Map.
  default = {}
}