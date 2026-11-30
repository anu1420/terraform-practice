sudo -i
sudo yum update -y
sudo yum install nginx -y 
sudo systemctl start nginx
echo "<h1>Welcome to StackSimplify ! AWS Infra created using Terraform in us-east-1 Region</h1>" > /usr/share/nginx/html/index.html
