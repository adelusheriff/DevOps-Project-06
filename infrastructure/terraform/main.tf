module "networking" {
  source = "./modules/networking"

  project_name        = var.project_name
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"

  az_1 = "us-east-1a"
  az_2 = "us-east-1b"

  my_ip = "102.88.111.234/32"
}

module "jenkins" {
  source = "./modules/jenkins"

  project_name     = var.project_name
  ami_id           = "ami-0c02fb55956c7d316"
  public_subnet_id = module.networking.public_subnet_id
  jenkins_sg_id    = module.networking.jenkins_sg_id

  key_name = "devops-project-06-key"
}

module "eks" {
  source = "./modules/eks"

  project_name      = var.project_name
  public_subnet_id  = module.networking.public_subnet_id
  private_subnet_id = module.networking.private_subnet_id
}
