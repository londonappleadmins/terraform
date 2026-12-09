provider "aws" {
  region = "us-east-1"
}

terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "3.76.1"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }

  backend "s3" {
    bucket       = "grahamgilbert-terraform"
    region       = "us-east-1"
    encrypt      = true
    key          = "laasite/terraform_state"
    use_lockfile = true
  }
}

variable "www_domain_name" {
  default = "www.londonappleadmins.org.uk"
}

variable "root_domain_name" {
  default = "londonappleadmins.org.uk"
}

variable "bucket_name" {
  default = "londonappleadmins"
}
