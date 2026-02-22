provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"
  cidr_block = var.cidr_block
  subnet_cidr = var.subnet_cidr
  availability_zone = var.availability_zone
}

module "sg" {
  source = "./modules/sg"
  vpc_id = module.vpc.vpc_id
}
module "ec2" {
  source = "./modules/ec2"
  subnet_id = module.vpc.subnet_id
  security_group_id = module.sg.sec_group_id
  instance_name = var.instance_name
  instance_type = var.instance_type
  ami = var.ami
}