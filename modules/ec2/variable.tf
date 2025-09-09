variable "env" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}

variable "iam_role_name" {
  description = "Name suffix for the IAM role"
  type        = string
  default     = "ec2-role"
}

variable "iam_instance_profile_name" {
  description = "Name suffix for the IAM instance profile"
  type        = string
  default     = "ec2-profile"
}

variable "assume_role_policy" {
  description = "IAM assume role policy in JSON format"
  type        = string
}
