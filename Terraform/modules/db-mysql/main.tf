resource "aws_db_subnet_group" "subnets_group" {
  name       = "${var.db_identifier}-subnet-group"
  subnet_ids = var.subnet_id

  tags = {
    Name = "${var.db_identifier}-subnet-group"
  }
}

resource "aws_db_instance" "mysql" {
  identifier              = var.db_identifier
  allocated_storage       = var.storage
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.medium"
  username                = var.db_username
  password                = var.db_password
  db_name                 = var.db_name
  publicly_accessible     = true
  skip_final_snapshot     = true
  deletion_protection     = false
  backup_retention_period = 7
  multi_az                = false

  vpc_security_group_ids  = [var.security_group_id]
  db_subnet_group_name    = aws_db_subnet_group.subnets_group.name

}