output "vpc_id" {
  value = aws_vpc.vpc-dev.id
}

output "subnet_id" {
  value = aws_subnet.vpc-dev-public-subnet-1.id
}

output "ec2_public_ip" {
  value = aws_instance.my-ec2-vm.public_ip
}

output "ec2_instance_id" {
  value = aws_instance.my-ec2-vm.id
}
