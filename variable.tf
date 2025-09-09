# === Backend & Provider ===
variable "region" {
  description = "AWS region to deploy infrastructure into"
  type        = string
}

variable "profile" {
  description = "AWS CLI profile to use"
  type        = string
}

variable "env" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "s3_bucket" {
  description = "S3 bucket for Terraform remote backend"
  type        = string
}

variable "dynamodb_table" {
  description = "DynamoDB table for Terraform state locking"
  type        = string
}

# === VPC ===
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "public_subnets" {
  description = "Map of public subnet details"
  type = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}

variable "private_subnets" {
  description = "Map of private subnet details"
  type = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}

# === EC2 ===
variable "ami_owner" {
  description = "AMI owner (amazon)"
  type        = string
}

variable "ami_name" {
  description = "AMI name pattern"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "Key pair name for EC2 SSH access"
  type        = string
}

variable "ec2_tags" {
  description = "Tags for EC2 instance"
  type        = map(string)
}

variable "ec2_assume_role_policy" {
  description = "IAM assume role policy for EC2"
  type        = string
}

# === ECS ===
variable "container_definitions_path" {
  type = string
}

variable "ecs_execution_policy" {
  description = "IAM policy for ECS task execution role"
  type        = string
}

variable "ecs_service_policy" {
  description = "IAM policy for ECS service role"
  type        = string
}

# === RDS ===
variable "rds_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "rds_db_name" {
  description = "Initial DB name for RDS"
  type        = string
}

variable "rds_db_username" {
  description = "Master username for RDS"
  type        = string
}

variable "rds_db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "rds_allocated_storage" {
  description = "Allocated storage size for RDS in GB"
  type        = number
}

variable "rds_engine" {
  description = "RDS engine"
  type        = string
}

variable "rds_engine_version" {
  description = "Version of the RDS engine"
  type        = string
}

# === ALB Health Check ===
variable "health_check_healthy_threshold" {
  type        = number
  description = "Number of successful checks before considering target healthy"
}

variable "health_check_unhealthy_threshold" {
  type        = number
  description = "Number of failed checks before considering target unhealthy"
}

variable "health_check_timeout" {
  type        = number
  description = "Health check response timeout in seconds"
}

variable "health_check_interval" {
  type        = number
  description = "Interval between health checks in seconds"
}

variable "health_check_path" {
  type        = string
  description = "Health check path"
}

variable "health_check_matcher" {
  type        = string
  description = "Expected HTTP response code(s)"
}

# === Security Group Rules ===
variable "alb_ingress_rules" {
  description = "List of ingress rules for ALB security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "ec2_ingress_rules" {
  description = "List of ingress rules for EC2 security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "ecs_ingress_rules" {
  description = "List of ingress rules for ECS security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "rds_ingress_rules" {
  description = "List of ingress rules for RDS security group"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "default_egress_rules" {
  description = "Default egress rules for security groups"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}
