# Instantiate the reusable web environment Child Module.
module "web_environment" {
  # Load the shared implementation from the local modules directory.
  source = "../../modules/web-environment"

  # Pass the staging environment name.
  environment = var.environment

  # Pass the isolated staging VPC range.
  vpc_cidr = var.vpc_cidr

  # Pass the isolated staging subnet range.
  subnet_cidr = var.subnet_cidr

  # Pass the simulated AMI identifier.
  ami_id = var.ami_id

  # Pass the Map whose keys provide stable instance identities.
  instances = var.instances

  # Pass the List used to generate dynamic ingress rules.
  ingress_ports = var.ingress_ports

  # Pass the tags defined by this environment.
  additional_tags = var.additional_tags
}