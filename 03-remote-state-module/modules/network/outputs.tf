# Outputs define the public return interface of the child module.
# The calling root module cannot directly access resources inside
# the child module, so the required values must be exposed explicitly.

# Return the ID of the VPC created by this module.
output "vpc_id" {
  # Reference the ID returned by the aws_vpc resource.
  value = aws_vpc.this.id

  # Document the purpose of this output for module consumers.
  description = "ID of the VPC created by the network module."
}

# Return the ID of the public subnet created by this module.
output "subnet_id" {
  # Reference the ID returned by the aws_subnet resource.
  value = aws_subnet.public.id

  # Document the purpose of this output for module consumers.
  description = "ID of the public subnet created by the network module."
}