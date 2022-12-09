provider "aws" {
  region = "us-east-2"
}

terraform {
  backend "s3" {
    encrypt = true
    region = "us-east-2"
    bucket = "awaketech"
    dynamodb_table = "terraform-locks"
    key    = "us-east-2/compute/terraform.tfstate"
  }
}