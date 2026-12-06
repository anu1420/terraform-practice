data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
}

resource "aws_launch_template" "app_lt" {
  name          = "three-tier-launch-template"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    aws_security_group.app_sg.id
  ]

  user_data = base64encode(<<-EOF
    #!/bin/bash
    dnf install httpd -y
    sed -i 's/^Listen 80$/Listen 8080/' /etc/httpd/conf/httpd.conf
    echo "Welcome to Three Tier Architecture" > /var/www/html/index.html
    systemctl enable --now httpd
  EOF
  )
}
