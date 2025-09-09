resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "${var.env}-${var.rds_subnet_group_name}"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.env}-${var.rds_subnet_group_name}"
  }
}

resource "aws_db_instance" "rds_instance" {
  identifier              = "${var.env}-${var.rds_identifier}"
  allocated_storage       = var.allocated_storage
  engine                  = var.engine
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  name                    = var.db_name
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids  = var.security_group_ids
  skip_final_snapshot     = var.skip_final_snapshot
  publicly_accessible     = var.publicly_accessible

  tags = {
    Name = "${var.env}-${var.rds_identifier}"
  }
}
