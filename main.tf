terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

}

locals {
  ec2_assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "ec2.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })

  container_definitions = file(var.container_definitions_path)

  ecs_execution_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = ["ecr:GetAuthorizationToken", "logs:*"],
      Resource = "*"
    }]
  })

  ecs_service_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = ["ecs:CreateCluster"],
      Resource = "*"
    }]
  })
}

# --- MODULES ---

module "vpc" {
  source               = "./modules/vpc"
  env                  = var.env
  vpc_cidr             = var.vpc_cidr
  vpc_name             = "vpc"
  igw_name             = "igw"
  enable_dns_support   = true
  enable_dns_hostnames = true
  public_subnets       = var.public_subnets
  private_subnets      = var.private_subnets
  tags                 = var.tags
}

module "alb" {
  source                           = "./modules/alb"
  env                              = var.env
  vpc_id                           = module.vpc.vpc_id
  subnet_ids                       = module.vpc.public_subnet_ids
  security_groups                  = [module.sg.alb_sg_id]
  health_check_healthy_threshold   = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  health_check_timeout             = var.health_check_timeout
  health_check_interval            = var.health_check_interval
  health_check_path                = var.health_check_path
  health_check_matcher             = var.health_check_matcher
}

module "ec2" {
  source                    = "./modules/ec2"
  env                       = var.env
  ami_owner                 = var.ami_owner
  ami_name                  = var.ami_name
  instance_type             = var.instance_type
  subnet_ids                = module.vpc.public_subnet_ids
  associate_public_ip       = true
  key_name                  = var.key_name
  instance_tags             = var.ec2_tags
  iam_role_name             = "ec2-role"
  iam_instance_profile_name = "ec2-profile"
  assume_role_policy        = local.ec2_assume_role_policy
}

module "ecs" {
  source                    = "./modules/ecs"
  env                       = var.env
  ecs_cluster_name          = "ecs-cluster"
  ecs_service_name          = "ecs-service"
  task_family               = "app-task"
  requires_compatibilities  = ["EC2"]
  network_mode              = "awsvpc"
  cpu                       = "256"
  memory                    = "512"
  execution_role_arn        = module.iam.ecs_execution_role_arn
  container_definitions     = local.container_definitions
  desired_count             = 2
  launch_type               = "EC2"
  subnet_ids                = module.vpc.private_subnet_ids
  security_groups           = [module.sg.ecs_sg_id]
  assign_public_ip          = false
  service_depends_on        = [module.iam.ecs_service_role]
  execution_policy_document = local.ecs_execution_policy
  service_policy_document   = local.ecs_service_policy
}

module "rds" {
  source              = "./modules/rds"
  env                 = var.env
  subnet_ids          = module.vpc.private_subnet_ids
  instance_class      = var.rds_instance_class
  db_name             = var.rds_db_name
  db_username         = var.rds_db_username
  db_password         = var.rds_db_password
  security_group_ids  = [module.sg.rds_sg_id]
  allocated_storage   = var.rds_allocated_storage
  engine              = var.rds_engine
  engine_version      = var.rds_engine_version
  skip_final_snapshot = true
  publicly_accessible = false
}
