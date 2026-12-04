provider "aws" {
  region = "eu-north-1"
}

module "main_ec2" {
  source = "../../_modules/ec2"
  
  ami_id = "ami-0d15c91f46485c2f1"
  instance_type = "t3.micro"
  instance_name = "dev1-ec2"
}

module "github_oidc" {
  source = "../../_modules/github_oidc"
  
  github_org    = "piotr-pietras"
  github_repo   = "aws-sandbox"
  github_branch = "main"
}