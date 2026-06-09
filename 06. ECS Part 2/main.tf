module "vpc" {
    source = "./modules/networking/vpc"
    vpc_cidr = var.vpc_cidr
}

module "ecr" {
    source = "./modules/ecr"
}

module "alb" {
  source = "./modules/networking/alb"
  vpc_id = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  cidr_block = var.cidr_block
}

module "ecs" {
  source = "./modules/ecs"
  repository_url = module.ecr.repository_url
  vpc_id           = module.vpc.vpc_id
  private_subnets  = module.vpc.private_subnets
  target_group_arn = module.alb.target_group_arn
  alb_sg_id        = module.alb.alb_sg_id
}