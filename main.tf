module "aws_vpc" {
  source = "./modules/vpc"

  vpc_cidr         = "10.0.0.0/16"

  public_subnet_1  = "10.0.1.0/24"
  public_subnet_2  = "10.0.2.0/24"

  private_subnet_1 = "10.0.10.0/24"
  private_subnet_2 = "10.0.20.0/24"

  az1 = "us-east-1a"
  az2 = "us-east-1b"
}

module "security" {

  source = "./modules/security"

  vpc_id = module.aws_vpc.vpc_id
}

module "iam" {

  source = "./modules/iam"
}

module "ec2" {

  source = "./modules/ec2"

  public_subnet_id = module.aws_vpc.public_subnet_1_id

  web_sg_id = module.security.web_sg_id

  instance_profile_name = module.iam.instance_profile_name

  key_name = var.key_name
}