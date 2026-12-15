terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket  = "heh-tfstate-staging-hmz71"
    key     = "application/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}