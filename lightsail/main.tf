
resource "aws_lightsail_instance" "server" {
  name              = "dev-team"
  availability_zone = "us-east-1b"
  blueprint_id      = "amazon_linux_2"
  bundle_id         = "nano_3_0"
  key_pair_name     = "week222key"
  tags = {
    env  = "dev"
    team = "devops"
  }
}

// this is the code for creating  vpc 
resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "terraform_vpc"
    env  = "devops"
  }
}

// subnet creation 


resource "aws_subnet" "public1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform_public_sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform_public_sub2"
  }
}


//creating private subnet

resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform_private_sub1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform_private_sub2"
  }
}




// creating internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "Terraform_IGW"
  }
}

//to create the security group

resource "aws_security_group" "sg" {
  name        = " Devop Security"
  description = "Allow SSH, HTTP, and custom app port"
  vpc_id      = aws_vpc.my_vpc.id 

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Custom App (8080)"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "example-security-group"
  }
}

 //creating S3bucket

resource "aws_s3_bucket" "devops" {
  bucket = "my-tf-test-bucket"

  tags = {
    Name        = "my s3 bucket statefile storage"
    Environment = "Dev"
  }
}



/* storing terraform state file in S3 bucket

terraform {
  backend "s3" {
    bucket = " my s3 bucket statefile storage"
    key    = "key/terraform.tfstate"
  }
}
*/


