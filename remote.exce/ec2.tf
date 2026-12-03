resource "aws_instance" "web9" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t3.micro"

  key_name = "remote-exce"

  tags = {
    Name = "remote-exec-demo"
  }

  connection {

    type = "ssh"

    user = "ec2-user"

    private_key = file("C:/users/ANU/OneDrive/Desktop/remote-exce.pem")

    host = self.public_ip

  }

  provisioner "remote-exec" {

    inline = [

      "sudo yum update -y",

      "sudo yum install nginx -y",

      "sudo systemctl start nginx",

      "sudo systemctl enable nginx"

    ]

  }

}


