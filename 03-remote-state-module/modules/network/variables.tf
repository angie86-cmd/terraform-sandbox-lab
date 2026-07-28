# Input variable for the CIDR block of the virtual private cloud.
# The root module supplies the environment-specific value.
variable "vpc_cidr" {
  # A CIDR block is represented as text, for example "10.0.0.0/16".
  type = string

  # This description appears in generated Terraform documentation
  # and helps other users understand the module interface.
  description = "CIDR block assigned to the VPC."

  # Validate the value before Terraform contacts the provider.
  # cidrnetmask() succeeds only when the input is a valid IPv4 CIDR.
  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

# Input variable for the CIDR block of the subnet.
# The subnet range must be supplied by the calling root module.
variable "subnet_cidr" {
  # The subnet CIDR is also represented as a string.
  type = string

  # Explain the purpose of the input.
  description = "CIDR block assigned to the subnet."

  # Reject malformed CIDR values during validation.
  validation {
    condition     = can(cidrnetmask(var.subnet_cidr))
    error_message = "subnet_cidr must be a valid IPv4 CIDR block."
  }
}

# Input variable identifying the deployment environment.
# The same module can therefore be reused for dev, staging or prod.
variable "environment" {
  # Environment names are textual values.
  type = string

  # The value will later be used in resource names and tags.
  description = "Deployment environment used for naming and tagging resources."

  # Limit the accepted values to known environments.
  validation {
    condition = contains(
      ["dev", "staging", "prod"],
      var.environment
    )

    error_message = "environment must be dev, staging, or prod."
  }
}