# Creating VPC
resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr
}

#Creating Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id
}

#Creating Subnets
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.public_az
  map_public_ip_on_launch = true
  tags = {
    Name = "public-subnet"
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = var.private_az
  map_public_ip_on_launch = true
  tags = {
    Name = "private-subnet"
  }
}

#Creating Route Tables
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = var.public_rt
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "public-route-table"
  }
}
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.myvpc.id
  route {
    cidr_block = var.private_rt
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "private-route-table"
  }
}

#Creating Subnet Association
resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "private_assoc" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
}

#Creating Security Groups
resource "aws_security_group" "webSg" {
  name   = var.name_sg
  vpc_id = aws_vpc.myvpc.id

  ingress {
    description = "HTTP from VPC"
    from_port   = var.from_port_http
    to_port     = var.to_port_http
    protocol    = var.protocol
    cidr_blocks = var.cidr_block
  }
  ingress {
    description = "SSH"
    from_port   = var.from_port_ssh
    to_port     = var.to_port_ssh
    protocol    = var.protocol
    cidr_blocks = var.cidr_block
  }

  egress {
    from_port   = var.from_port
    to_port     = var.to_port
    protocol    = var.protocol_egress
    cidr_blocks = var.cidr_block
  }

  tags = {
    Name = "Web-sg"
  }
}

# Creating S3 Bucket
resource "aws_s3_bucket" "example" {
  bucket = var.bucket_name
}

# Creating Ec2-instance with the VPC
resource "aws_instance" "webserver1" {
  ami                    = var.ami
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.webSg.id]
  subnet_id              = aws_subnet.public_subnet.id
  user_data_base64              = base64encode(file("userdata.sh"))
  tags = {
    Name = server1
  }
}

resource "aws_instance" "webserver2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.webSg.id]
  subnet_id              = aws_subnet.private_subnet.id
  user_data_base64       = base64encode(file("userdata1.sh"))
  tags = {
    Name = "server-2"
  }
}

#create alb
resource "aws_lb" "myalb" {
  name               = var.name_lb
  internal           = var.internal_lb
  load_balancer_type = var.load_balancer_type
  security_groups    = [aws_security_group.webSg.id]
  subnets            = [aws_subnet.public_subnet.id, aws_subnet.private_subnet.id]

  tags = {
    Name = "web"
  }
}

# Creating Load Balancer
resource "aws_lb_target_group" "tg" {
  name     = var.name_tg
  port     = var.port
  protocol = var.protocol_tg_lb
  vpc_id   = aws_vpc.myvpc.id

  health_check {
    path = var.path_hc
    port = var.port_hc
    protocol = var.protocol_tg_lb    
    matcher  = var.matcher
  }
}

# Attaching Load Balancer
resource "aws_lb_target_group_attachment" "attach1" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = aws_instance.webserver1.id
  port             = var.port
}

resource "aws_lb_target_group_attachment" "attach2" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id        = aws_instance.webserver2.id
  port             = var.port
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.myalb.arn
  port              = var.port
  protocol          = var.protocol_tg_lb

  default_action {
    target_group_arn = aws_lb_target_group.tg.arn
    type             = var.type
  }
}

