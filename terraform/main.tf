# Multi-region provider configuration

provider "aws" {
  region = "us-east-1"
  alias  = "nv"
}

provider "aws" {
  region = "ap-south-1"
  alias  = "mumbai"
}

# EC2 instance in US East (N. Virginia)
resource "aws_instance" "sbox_nv" {
  provider      = aws.nv
  ami           = "ami-02dfbd4ff395f2a1b"
  instance_type = "t3.micro"
  key_name      = "todo-keypair"

  tags = {
    Name = "sbox-nv"
  }
}

# EC2 instance in Mumbai region
resource "aws_instance" "sbox_mumbai" {
  provider      = aws.mumbai
  ami           = "ami-0f559c3642608c138"
  instance_type = "t3.micro"
  key_name      = "mumbai-key"

  tags = {
    Name = "sbox-mumbai"
  }
}