variable "env" {
  description = "Environment (e.g., dev, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "VPC name suffix"
  type        = string
  default     = "vpc"
}

variable "igw_name" {
  description = "Internet Gateway name suffix"
  type        = string
  default     = "igw"
}

variable "enable_dns_hostnames" {
  type        = bool
  default     = true
  description = "Enable DNS hostnames for the VPC"
}

variable "enable_dns_support" {
  type        = bool
  default     = true
  description = "Enable DNS support for the VPC"
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "public_subnets" {
  description = "Map of public subnet configurations"
  type = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}

variable "private_subnets" {
  description = "Map of private subnet configurations"
  type = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}
