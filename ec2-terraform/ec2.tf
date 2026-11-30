resource "aws_instance" "ec2" {
  ami                    = "ami-0aacbf72109c53c0c"
  instance_type          = var.instance_type
  key_name               = "anu"
  user_data              =file("apache-install.sh")
  vpc_security_group_ids = [aws_security_group.vpc-ssh.id, aws_security_group.vpc-web.id]
  tags = {
    "Name" = "ec2"
  }
}
