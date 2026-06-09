data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
}

resource "aws_subnet" "public" {
  for_each = { for i, az in slice(data.aws_availability_zones.available.names, 0, 2) : az => i }

  vpc_id = aws_vpc.main.id
  cidr_block = cidrsubnet(aws_vpc.main.cidr_block, 8, each.value)
  availability_zone = each.key
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet-task6-${each.key}"
  }
}

resource "aws_subnet" "private" {
  for_each = { for i, az in slice(data.aws_availability_zones.available.names, 0, 2) : az => i + 2 }

  vpc_id = aws_vpc.main.id
  cidr_block = cidrsubnet(aws_vpc.main.cidr_block, 8, each.value)
  availability_zone = each.key

  tags = {
    Name = "private-subnet-task6-${each.key}"
  }
}

resource "aws_eip" "eip" {
    domain = "vpc"
}

resource "aws_nat_gateway" "main" {
    allocation_id = aws_eip.eip.id
    subnet_id = values(aws_subnet.public)[0].id

    tags = {
        Name = "main-nat-task6"
    }

    depends_on = [aws_internet_gateway.main]
}

resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id

    tags = {
        Name = "main-internet_gateway"
    }
  
}

resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = var.cidr_block
        gateway_id = aws_internet_gateway.main.id
    }
    tags = {
        Name = "public-routetable-task6-"
    }
  
}

resource "aws_route_table" "private" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = var.cidr_block
        nat_gateway_id = aws_nat_gateway.main.id
    }
    tags = {
        Name = "private-routetable-task6-"
    }
  
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public
  subnet_id = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private
  subnet_id = each.value.id
  route_table_id = aws_route_table.private.id
}