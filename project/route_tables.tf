resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}
resource "aws_route_table" "private_app_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }

  tags = {
    Name = "private-app-route-table"
  }
}
resource "aws_route_table" "private_db_rt" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "private-db-route-table"
  }
}
resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public_rt.id
}
resource "aws_route_table_association" "app_1" {
  subnet_id      = aws_subnet.app_private_1.id
  route_table_id = aws_route_table.private_app_rt.id
}

resource "aws_route_table_association" "app_2" {
  subnet_id      = aws_subnet.app_private_2.id
  route_table_id = aws_route_table.private_app_rt.id
}
resource "aws_route_table_association" "db_1" {
  subnet_id      = aws_subnet.db_private_1.id
  route_table_id = aws_route_table.private_db_rt.id
}

resource "aws_route_table_association" "db_2" {
  subnet_id      = aws_subnet.db_private_2.id
  route_table_id = aws_route_table.private_db_rt.id
}

