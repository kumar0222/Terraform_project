module "networking" {
source = "./modules/networking"
vpc_cidr = var.vpc_cidr
public_subnet_cidr = var.public_subnet_cidr
}


module "security" {
source = "./modules/security"
vpc_id = module.networking.vpc_id
}


module "ec2" {
source = "./modules/ec2"
subnet_id = module.networking.subnet_id
security_group_ids = [module.security.sg_id]
instance_type = var.instance_type
ami_id = var.ami_id
key_name = var.key_name
}