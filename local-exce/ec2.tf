resource "aws_instance" "myserver" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = var.instance_type

  provisioner "local-exec" {
    command = "echo EC2 instance created successfully > ec2.txt"
  }
}
