
resource "aws_db_subnet_group" "this" {
  name       = "tracknow-db-subnet"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "mysql" {
  identifier              = "tracknow-mysql"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  username                = "admin"
  password                = "Admin123!Change"
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  skip_final_snapshot     = true
  publicly_accessible     = false
}
