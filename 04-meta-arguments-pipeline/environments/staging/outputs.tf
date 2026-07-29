# Expose the VPC ID returned by the Child Module.
output "vpc_id" {
  # Describe the returned value.
  description = "ID of the staging VPC."

  # Read the value from the Child Module.
  value = module.web_environment.vpc_id
}

# Expose the subnet ID returned by the Child Module.
output "subnet_id" {
  # Describe the returned value.
  description = "ID of the staging public subnet."

  # Read the value from the Child Module.
  value = module.web_environment.subnet_id
}

# Expose the security group ID returned by the Child Module.
output "security_group_id" {
  # Describe the returned value.
  description = "ID of the staging web security group."

  # Read the value from the Child Module.
  value = module.web_environment.security_group_id
}

# Expose instance IDs while preserving stable Map keys.
output "instance_ids" {
  # Describe the output structure.
  description = "Map of staging instance names to instance IDs."

  # Forward the Map created by the Child Module.
  value = module.web_environment.instance_ids
}

# Expose private IP addresses while preserving stable Map keys.
output "instance_private_ips" {
  # Describe the output structure.
  description = "Map of staging instance names to private IP addresses."

  # Forward the Map created by the Child Module.
  value = module.web_environment.instance_private_ips
}