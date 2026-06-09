vpc_cidr            = "192.168.0.0/16"
public_subnet_cidr  = "192.168.1.0/24"
private_subnet_cidr = "192.168.2.0/24"
public_az           = "ap-south-1a"
private_az          = "ap-south-1b"

public_rt  = "0.0.0.0/0"
private_rt = "0.0.0.0/0"

# sg
name_sg         = "web"
from_port_http  = 80
to_port_http    = 80
protocol        = "tcp"
cidr_block      = ["0.0.0.0/0"]
from_port_ssh   = 22
to_port_ssh     = 22
from_port       = 0
to_port         = 0
protocol_egress = "-1"

#bucket 
bucket_name = "terraform-s3-test-shravya-1555"

#server
ami           = "ami-07a00cf47dbbc844c"
instance_type = "t3.micro"

#lb
name_lb            = "myalb"
internal_lb        = false
load_balancer_type = "application"

#tg
name_tg        = "myTG"
port           = 80
protocol_tg_lb = "HTTP"
path_hc        = "/"
port_hc        = "traffic-port"
type           = "forward"
matcher        = "200"