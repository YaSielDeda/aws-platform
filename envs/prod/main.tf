provider "aws" {
  region = var.region
}

module "s3" {
  source = "../../modules/s3"
}

module "cloudfront" {
  source = "../../modules/cloudfront"

  domain_name    = module.s3.domain_name
  cloudfront_acl = module.s3.cloudfront_acl
  arn            = module.s3.arn
  bucket         = module.s3.bucket
  alb_dns_name   = module.alb.alb_dns_name
}

module "kubernetes" {
  count = var.enable_k8s ? 1 : 0

  source = "../../modules/ec2"

  default_security_group_id = module.vpc.default_security_group_id
  private_subnets              = module.vpc.private_subnets
  public_subnets               = module.vpc.public_subnets
  vpc_id                       = module.vpc.vpc_id
  alb_security_group_id        = module.alb.security_group_id

  # instance_type = var.instance_type 
  # instance_name = var.instance_name
}

module vpc {
  source = "../../modules/vpc"
}

module alb {
  source = "../../modules/alb"

  public_subnets = module.vpc.public_subnets
  vpc_id         = module.vpc.vpc_id
  zone_id        = module.cloudfront.zone_id

  instance_ids = var.enable_k8s ? module.kubernetes[0].worker_instance_ids : {}
}

module rds {
  count = var.enable_rds ? 1 : 0

  source = "../../modules/rds"
  private_subnet_ids              = module.vpc.private_subnets
  vpc_id                          = module.vpc.vpc_id
  db_password                     = var.db_password
  k8s_nodes                       = var.enable_k8s ? module.kubernetes[0].k8s_nodes_sg : ""
}
