# Build the common tag Map once and reuse it across all resources.
locals {
  # Merge optional caller-supplied tags with mandatory laboratory tags.
  common_tags = merge(
    # Add the optional tags first.
    var.additional_tags,

    # Add mandatory tags afterwards so they cannot be overwritten.
    {
      # Identify the environment that owns the resource.
      Environment = var.environment

      # Record that the resource lifecycle is managed through Terraform.
      ManagedBy = "Terraform"

      # Identify the VelpTEC learning laboratory.
      Lab = "VelpTEC-Terraform-Exkurs"
    }
  )
}

# Create one isolated virtual network for the environment.
resource "aws_vpc" "this" {
  # Assign the environment-specific CIDR supplied by the Root Module.
  cidr_block = var.vpc_cidr

  # Apply the shared tags and add a resource-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      # Produce names such as dev-vpc or staging-vpc.
      Name = "${var.environment}-vpc"
    }
  )
}

# Create one subnet inside the environment VPC.
resource "aws_subnet" "public" {
  # Establish an implicit dependency on the VPC through its ID.
  vpc_id = aws_vpc.this.id

  # Assign the environment-specific subnet CIDR.
  cidr_block = var.subnet_cidr

  # Request public IP assignment for instances launched in this subnet.
  map_public_ip_on_launch = true

  # Apply the shared tags and add a subnet-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      # Produce names such as dev-public-subnet.
      Name = "${var.environment}-public-subnet"
    }
  )
}

# Create one security group shared by the environment's web instances.
resource "aws_security_group" "web" {
  # Use a prefix so Terraform can create a replacement before deleting the old group.
  name_prefix = "${var.environment}-web-"

  # Document the purpose of the security group.
  description = "Web ingress rules for the ${var.environment} environment."

  # Attach the security group to the environment VPC.
  vpc_id = aws_vpc.this.id

  # Generate one ingress block for every distinct port.
  dynamic "ingress" {
    # Convert the input List into a Set.
    # Duplicate ports are removed before Terraform creates the blocks.
    for_each = toset(var.ingress_ports)

    # Define the content of each generated ingress block.
    content {
      # Document the port represented by this rule.
      description = "Allow TCP port ${ingress.value}"

      # Use the current Set value as the beginning of the port range.
      from_port = ingress.value

      # Use the same value as the end of the range.
      to_port = ingress.value

      # Allow TCP traffic.
      protocol = "tcp"

      # Allow traffic from every IPv4 address for this learning laboratory.
      cidr_blocks = [
        "0.0.0.0/0"
      ]
    }
  }

  # Declare one static outbound rule.
  egress {
    # A value of zero is used with protocol -1 to represent all traffic.
    from_port = 0

    # A value of zero is used with protocol -1 to represent all traffic.
    to_port = 0

    # Protocol -1 allows every protocol.
    protocol = "-1"

    # Allow outbound traffic to every IPv4 address.
    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  # Apply the shared tags and add a security-group-specific Name tag.
  tags = merge(
    local.common_tags,
    {
      # Produce names such as dev-web-sg.
      Name = "${var.environment}-web-sg"
    }
  )
}

# Create one compute instance for every entry in the instances Map.
resource "aws_instance" "web" {
  # Iterate over the Map using its stable string keys.
  for_each = var.instances

  # Use the AMI supplied by the calling Root Module.
  ami = var.ami_id

  # Read the instance type from the current Map value.
  instance_type = each.value

  # Place every instance inside the environment subnet.
  subnet_id = aws_subnet.public.id

  # Attach the shared web security group to every instance.
  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  # Protect the instance lifecycle.
  lifecycle {
    # Create a replacement before deleting the existing instance.
    create_before_destroy = true

    # Reject plans that would destroy a managed instance.
    prevent_destroy = true
  }

  # Apply shared tags and identify the individual Map instance.
  tags = merge(
    local.common_tags,
    {
      # Use the stable Map key as the human-readable resource name.
      Name = each.key

      # Identify the responsibility of the instance.
      Role = "web"
    }
  )
}