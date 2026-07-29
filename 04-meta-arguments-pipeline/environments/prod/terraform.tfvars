# Select the production environment.
environment = "prod"

# Assign an isolated network range to the production VPC.
vpc_cidr = "10.60.0.0/16"

# Assign a subnet contained inside the production VPC.
subnet_cidr = "10.60.1.0/24"

# Use a simulated AMI identifier accepted by LocalStack.
ami_id = "ami-12345678"

# Define production instances using stable string keys.
instances = {
  # Create the first production web instance.
  "web-01" = "t3.medium"

  # Create the second production web instance.
  "web-02" = "t3.medium"

  # Create the production worker instance.
  "worker-01" = "t3.medium"
}

# Generate only the ingress rules required in production.
ingress_ports = [
  # Expose HTTP traffic.
  80,

  # Expose HTTPS traffic.
  443
]

# Apply production-specific tags.
additional_tags = {
  # Associate the resources with the chapter 4 exercise.
  Exercise = "04.3.E.01"

  # Record that this remains a LocalStack simulation.
  Platform = "LocalStack"

  # Identify this configuration as the production stage.
  DeploymentStage = "Production"

  # Record the planned Make integration.
  Automation = "Make-planned"
}