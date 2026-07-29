# Expose the VPC ID returned by the Child Module.
output "vpc_id" {
  # Explain the output.
  description = "ID of the development VPC."

  # Read the value from the Child Module interface.
  value = module.web_environment.vpc_id
}

# Expose the subnet ID returned by the Child Module.
output "subnet_id" {
  # Explain the output.
  description = "ID of the development public subnet."

  # Read the value from the Child Module interface.
  value = module.web_environment.subnet_id
}

# Expose the security group ID returned by the Child Module.
output "security_group_id" {
  # Explain the output.
  description = "ID of the development web security group."

  # Read the value from the Child Module interface.
  value = module.web_environment.security_group_id
}

# Expose the instance IDs while preserving their stable Map keys.
output "instance_ids" {
  # Explain the output structure.
  description = "Map of development instance names to instance IDs."

  # Forward the Map produced by the Child Module.
  value = module.web_environment.instance_ids
}

# Expose the instance private IP addresses.
output "instance_private_ips" {
  # Explain the output structure.
  description = "Map of development instance names to private IP addresses."

  # Forward the Map produced by the Child Module.
  value = module.web_environment.instance_private_ips
}