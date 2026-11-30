# Resource-8: Create EC2 Instance
resource "aws_instance" "my-ec2-vm" {
  ami = "ami-0be2609ba883822ec" # Amazon Linux
  instance_type = var.instance_type
  subnet_id = aws_subnet.vpc-dev-public-subnet-1.id
  key_name = "anu"
      user_data = file("apache-install.sh") 
  vpc_security_group_ids = [ aws_security_group.dev-vpc-sg.id ]
}
