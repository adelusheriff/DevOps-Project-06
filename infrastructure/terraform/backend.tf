terraform {
  backend "s3" {
    bucket         = "assawti-terraform-state"
    key            = "devops-project-06/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}


