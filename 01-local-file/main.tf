terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

resource "local_file" "test" {
  filename = "test.txt"
  content  = "Hallo Terraform - created by Infrastructure as Code"
}