# Instantiate the reusable web environment Child Module.
module "web_environment" {
  # Load the module from the repository's local modules directory.
  source = "../../modules/web-environment"

  # Pass the development environment name.
  environment = var.environment

  # Pass the development VPC network range.
  vpc_cidr = var.vpc_cidr

  # Pass the development subnet network range.
  subnet_cidr = var.subnet_cidr

  # Pass the simulated machine image identifier.
  ami_id = var.ami_id

  # Pass the Map whose stable keys identify the compute instances.
  instances = var.instances

  # Pass the List used to generate the dynamic ingress blocks.
  ingress_ports = var.ingress_ports

  # Pass tags specific to the SMID/VelpTEC learning context.
  additional_tags = var.additional_tags
}