resource "aws_db_subnet_group" "db_subnet" {

  name = "three-tier-db-subnet"

  subnet_ids = [
    aws_subnet.db_private_1.id,
    aws_subnet.db_private_2.id
  ]

  tags = {
    Name = "three-tier-db-subnet"
  }
}
resource "aws_db_instance" "mysql" {

  identifier = "three-tier-mysql"

  engine         = "mysql"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"

  db_name  = "employee"
  username = var.db_username
  password = var.db_password

  db_subnet_group_name = aws_db_subnet_group.db_subnet.name

  vpc_security_group_ids = [
    aws_security_group.db_sg.id
  ]

  publicly_accessible = false

  multi_az = false

  skip_final_snapshot = true

  deletion_protection = false

  tags = {
    Name = "three-tier-mysql"
  }
}
