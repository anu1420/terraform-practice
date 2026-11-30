
output "rds_endpoint" {
  value = aws_db_instance.mydb.endpoint
}

output "rds_address" {
  value = aws_db_instance.mydb.address
}

