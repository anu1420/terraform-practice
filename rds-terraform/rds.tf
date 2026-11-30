
# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Get default VPC subnets
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Create DB subnet group
resource "aws_db_subnet_group" "rds_subnet" {
  name       = "terraform-db-subnet"
  subnet_ids = data.aws_subnets.default.ids
}

# Create RDS MySQL database
resource "aws_db_instance" "mydb" {
  identifier        = "terraform-mysql-db"
  allocated_storage = 20
  storage_type      = "gp3"

  engine         = "mysql"
  instance_class = "db.t3.micro"

  db_name  = "employee"
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.rds_subnet.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = true
  skip_final_snapshot = true
}

