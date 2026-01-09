#==================================
# VPS, Subnets and Ig configuration
#==================================

resource "aws_vpc" "test2_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "mi-vpc-principal"
  }
}

resource "aws_subnet" "tst2_sbnt_public" {

  cidr_block              = "10.0.1.0/24"
  vpc_id                  = aws_vpc.test2_vpc.id
  map_public_ip_on_launch = true

}

resource "aws_subnet" "tst2_sbnt_private" {

  cidr_block              = "10.0.2.0/24"
  vpc_id                  = aws_vpc.test2_vpc.id
  map_public_ip_on_launch = false

}


resource "aws_internet_gateway" "ig_vps_tst2" {

  vpc_id = aws_vpc.test2_vpc.id
  tags = {
    Name = "igw-principal"
  }
}


#==================================
# Routing table configuration
#==================================

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.test2_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.ig_vps_tst2.id
  }

  tags = {
    Name = "public_rt_vps_tst2"
  }
}

resource "aws_route_table_association" "public_assoc" {
  subnet_id      = aws_subnet.tst2_sbnt_public.id
  route_table_id = aws_route_table.public_rt.id
}

#==================================
#Security group configuration
#==================================

resource "aws_security_group" "allow_http" {
  name        = "allow_http_traffic"
  description = "allow the http traffic to the public subnt"
  vpc_id      = aws_vpc.test2_vpc.id

  #in rules
  ingress {
    description = "http from vpc"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #out rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
