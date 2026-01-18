terraform {
  backend "s3" {
    bucket         = "multi-tenant-jenkins-sf"
    region         = "ap-south-1"
    key            = "azure/terraform.tfstate"
    dynamodb_table = "terraform-lock"
  }
}