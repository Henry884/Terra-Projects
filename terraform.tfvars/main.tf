module "vpc" {
  source       = "./modules/vpc"
  cidr_block   = "10.0.0.0/16"
  subnet_cidr  = "10.0.1.0/24"
}

module "ec2" {
  source     = "./modules/ec2"
  subnet_id  = module.vpc.subnet_id
  vpc_id     = module.vpc.vpc_id
  ami        = var.ami
}