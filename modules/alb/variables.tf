variable "env" {
  description = "Deployment environment name (e.g., dev, prod)"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
}

variable "sg_name" {
  description = "Security Group name suffix"
  type        = string
  default     = "alb-sg"
}

variable "sg_description" {
  description = "Description for the ALB Security Group"
  type        = string
  default     = "Allow HTTP traffic"
}

variable "ingress_rules" {
  description = "List of ingress rules"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "egress_rules" {
  description = "List of egress rules"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}
