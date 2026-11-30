sudo -i
sudo yum update -y
sudo yum install nginx -y
sudo systemctl start nginx
echo "<html><body><div>Welcome to StackSimplify ! AWS Infra created using Terraform</div></body></html>" > /usr/share/nginx/html/index.html
