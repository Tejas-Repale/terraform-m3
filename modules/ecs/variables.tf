variable "env" {
  description = "Environment name"
  type        = string
}

variable "ecs_cluster_name" {
  description = "Name suffix for ECS cluster"
  type        = string
  default     = "ecs-cluster"
}

variable "ecs_service_name" {
  description = "Name suffix for ECS service"
  type        = string
  default     = "ecs-service"
}

variable "task_family" {
  description = "Task definition family name"
  type        = string
}

variable "requires_compatibilities" {
  description = "Launch types supported by task"
  type        = list(string)
}

variable "network_mode" {
  description = "Task network mode"
  type        = string
}

variable "cpu" {
  description = "Task CPU value"
  type        = string
}

variable "memory" {
  description = "Task memory value"
  type        = string
}

variable "execution_role_arn" {
  description = "ARN of the IAM execution role"
  type        = string
}

variable "container_definitions" {
  description = "JSON string of container definitions"
  type        = string
}

variable "desired_count" {
  description = "Number of ECS tasks to run"
  type        = number
}

variable "launch_type" {
  description = "ECS launch type"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs"
  type        = list(string)
}

variable "security_groups" {
  description = "List of security group IDs"
  type        = list(string)
}

variable "assign_public_ip" {
  description = "Whether to assign public IP"
  type        = bool
}

variable "service_depends_on" {
  description = "List of dependencies for ECS service"
  type        = list(any)
  default     = []
}
