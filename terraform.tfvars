# === Backend and Provider ===
region         = "ap-south-1"
profile        = "default"
env            = "dev"
s3_bucket      = "my-tf-state-bucket"
dynamodb_table = "my-tf-lock-table"

# === VPC ===
vpc_cidr = "10.0.0.0/16"
azs      = ["ap-south-1a", "ap-south-1b"]

public_subnets = {
  public-a = {
    cidr_block = "10.0.1.0/24"
    az         = "ap-south-1a"
    name       = "public-subnet-a"
  }
  public-b = {
    cidr_block = "10.0.2.0/24"
    az         = "ap-south-1b"
    name       = "public-subnet-b"
  }
}

private_subnets = {
  private-a = {
    cidr_block = "10.0.3.0/24"
    az         = "ap-south-1a"
    name       = "private-subnet-a"
  }
  private-b = {
    cidr_block = "10.0.4.0/24"
    az         = "ap-south-1b"
    name       = "private-subnet-b"
  }
}

tags = {
  Project = "3Tier-demo"
  Owner   = "demo"
}

# === EC2 ===
ami_owner     = "amazon"
ami_name      = "amzn2-ami-hvm-*-x86_64-gp2"
instance_type = "t2.micro"
key_name      = "my-key"

ec2_tags = {
  Name = "dev-web"
}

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

# === ECS ===
container_definitions = file("container_definitions.json")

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

# === RDS ===
rds_instance_class    = "db.t3.micro"
rds_db_name           = "mydb1"
rds_db_username       = "admin"
rds_db_password       = "Password123"
rds_allocated_storage = 20
rds_engine            = "mysql"
rds_engine_version    = "8.0"

# === ALB Health Check ===
health_check_healthy_threshold   = 2
health_check_unhealthy_threshold = 2
health_check_timeout             = 5
health_check_interval            = 30
health_check_path                = "/"
health_check_matcher             = "200-299"

# === Security Groups (Reusable Rules) ===
alb_ingress_rules = [
  {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

ec2_ingress_rules = [
  {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

ecs_ingress_rules = [
  {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]

rds_ingress_rules = [
  {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
]

default_egress_rules = [
  {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
]
