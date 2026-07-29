# Select the development environment.
environment = "dev"

# Assign an isolated network range to the development VPC.
vpc_cidr = "10.40.0.0/16"

# Assign a subnet contained within the development VPC range.
subnet_cidr = "10.40.1.0/24"

# Use a simulated AMI identifier accepted by LocalStack.
ami_id = "ami-12345678"

# Define the compute instances using stable string keys.
instances = {
  # Keep the first existing web instance.
  "web-01" = "t3.micro"

  # Keep the second existing web instance.
  "web-02" = "t3.micro"

  # Add a third web instance with a new stable key.
  "web-03" = "t3.micro"

  # Keep the existing worker instance.
  "worker-01" = "t3.small"
}

# Generate one dynamic ingress block for every distinct port.
ingress_ports = [
  # Expose HTTP traffic.
  80,

  # Expose HTTPS traffic.
  443,

  # Expose the development application port.
  8080
]

# Apply additional tags to every resource created by the module.
additional_tags = {
  # Associate the resources with the chapter 4 exercise.
  Exercise = "04.3.E.01"

  # Record that the environment is a local simulation.
  Platform = "LocalStack"

  # Identify the future automation extension.
  Automation = "Make-planned"
}