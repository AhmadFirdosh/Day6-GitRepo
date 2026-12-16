resource "aws_vpc" "VPC_Ahmad" {
    cidr_block = "10.0.0.0/16"
    tags = {
        name = "VPC_Ahmad"
    }
}
resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-west-2a"
    tags = {
        name = "Private_Subnet_Ahmad"
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    tags = {
        name = "IGW_Ahmad"
    }
}