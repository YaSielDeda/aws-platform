resource "aws_db_subnet_group" "postgres" {
  name       = "dev-postgres-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "dev-postgres-subnet-group"
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "dev-postgres"

  engine         = "postgres"
  engine_version = "16"

  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 50
  storage_type          = "gp3"

  db_name  = "app"
  username = "postgres"
  password = var.db_password

  port = 5432

  publicly_accessible = false
  skip_final_snapshot  = true

  vpc_security_group_ids = [aws_security_group.postgres.id]
  db_subnet_group_name    = aws_db_subnet_group.postgres.name

  backup_retention_period = 0

  deletion_protection = false

  apply_immediately = true

  # ⚠️ ключевая штука для экономии:
  # позволяет stop/start через console / cli
  auto_minor_version_upgrade = false

  tags = {
    Name = "dev-postgres"
  }
}