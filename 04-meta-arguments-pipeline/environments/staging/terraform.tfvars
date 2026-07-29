# Select the staging environment.
environment = "staging"

# Assign an isolated network range to the staging VPC.
vpc_cidr = "10.50.0.0/16"

# Assign a subnet contained inside the staging VPC.
subnet_cidr = "10.50.1.0/24"

# Use a simulated AMI identifier accepted by LocalStack.
ami_id = "ami-12345678"

# Define staging instances using stable string keys.
instances = {
  # Create the first staging web instance.
  "web-01" = "t3.small"

  # Create the second staging web instance.
  "web-02" = "t3.small"

  # Create a staging worker instance.
  "worker-01" = "t3.small"
}

# Generate one ingress rule for every distinct TCP port.
ingress_ports = [
  # Expose HTTP.
  80,

  # Expose HTTPS.
  443,

  # Expose the application test port.
  8080
]

# Apply staging-specific tags.
additional_tags = {
  # Associate the resources with the chapter 4 exercise.
  Exercise = "04.3.E.01"

  # Record that the environment uses a local emulator.
  Platform = "LocalStack"

  # Identify the intended deployment phase.
  DeploymentStage = "PreProduction"

  # Record the planned Make integration.
  Automation = "Make-planned"
}