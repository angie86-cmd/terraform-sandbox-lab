# Root-module outputs expose selected results from the child module.
# They make the final infrastructure IDs visible after terraform apply.

# Expose the VPC ID returned by the network child module.
output "vpc_id" {
  # Access the child-module output through:
  # module.<module_name>.<output_name>
  value = module.network.vpc_id

  # Describe the value displayed by Terraform.
  description = "ID of the development VPC."
}

# Expose the subnet ID returned by the network child module.
output "subnet_id" {
  # Read the subnet_id output from module "network".
  value = module.network.subnet_id

  # Describe the value displayed by Terraform.
  description = "ID of the development public subnet."
}