# Expose the ID of the environment VPC.
output "vpc_id" {
  # Explain the meaning of the output.
  description = "ID of the VPC created for the environment."

  # Return the provider-generated VPC identifier.
  value = aws_vpc.this.id
}

# Expose the ID of the environment subnet.
output "subnet_id" {
  # Explain the meaning of the output.
  description = "ID of the public subnet created for the environment."

  # Return the provider-generated subnet identifier.
  value = aws_subnet.public.id
}

# Expose the ID of the web security group.
output "security_group_id" {
  # Explain the meaning of the output.
  description = "ID of the security group used by the web instances."

  # Return the provider-generated security group identifier.
  value = aws_security_group.web.id
}

# Expose every instance ID while preserving its stable Map key.
output "instance_ids" {
  # Explain that the result is a Map rather than an ordered List.
  description = "Map of stable instance names to provider-generated instance IDs."

  # Transform the Resource Map into a simpler name-to-ID Map.
  value = {
    # Keep the original for_each key and return only the instance ID.
    for instance_name, instance in aws_instance.web :
    instance_name => instance.id
  }
}

# Expose every private IP while preserving the instance identity.
output "instance_private_ips" {
  # Describe the structure of the output.
  description = "Map of stable instance names to private IP addresses."

  # Transform the Resource Map into a name-to-private-IP Map.
  value = {
    # Keep the stable instance name as the output key.
    for instance_name, instance in aws_instance.web :
    instance_name => instance.private_ip
  }
}