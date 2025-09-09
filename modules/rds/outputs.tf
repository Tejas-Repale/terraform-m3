output "rds_endpoint" {
  value = aws_db_instance.rds_instance.endpoint
}

output "rds_identifier" {
  value = aws_db_instance.rds_instance.id
}

output "rds_subnet_group_name" {
  value = aws_db_subnet_group.rds_subnet_group.name
}
