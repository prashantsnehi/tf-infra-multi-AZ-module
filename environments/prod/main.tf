module "network" {
  source   = "../../modules/network"
  vpc_cidr = var.vpc_cidr
}

module "compute" {
  source = "../../modules/compute"

  vpc_id           = module.network.vpc_id
  public_subnets   = module.network.public_subnets
  ami              = var.ami
  instance_type    = var.instance_type
  key_name         = var.key_name
  public_key_path  = var.public_key_path
  my_ip            = var.my_ip
}