resource "aws_instance" "ec2_example" {

    ami ="ami-02fffd5f990bcc920"
    instance_type = "t2.micro" 
    key_name= "vcube-11am"
    vpc_security_group_ids = [aws_security_group.main.id]

  provisioner "file" {
    source      = "C:/Users/ANU/OneDrive/Desktop/vamsi/hello.txt"
    destination = "/home/ubuntu/hello.txt"
  }
  connection {
      type        = "ssh"
      host        = self.public_ip
      user        = "ubuntu"
      private_key = file("C:/Users/ANU/OneDrive/Desktop/keys/vcube156")
      timeout     = "4m"
   }
}

resource "aws_security_group" "main" {
  egress = [
    {
      cidr_blocks      = [ "0.0.0.0/0", ]
      description      = ""
      from_port        = 0
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      protocol         = "-1"
      security_groups  = []
      self             = false
      to_port          = 0
    }
  ]
 ingress                = [
   {
     cidr_blocks      = [ "0.0.0.0/0", ]
     description      = ""
     from_port        = 22
     ipv6_cidr_blocks = []
     prefix_list_ids  = []
     protocol         = "tcp"
     security_groups  = []
     self             = false
     to_port          = 22
  }
  ]
}

resource "aws_key_pair" "deployer" {
  key_name   = "vcube-11am"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ8q3lzv6TPY16DoQTP3TtIAHLB5ehHLvZpEkq30QnrI ANU@CHANDARARAO"
}
