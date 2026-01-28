data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "ec2_instance" {
  #   ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  # To use a specific provider alias, add e.g. 'provider = aws.some_alias' here after defining the aliased provider in your configuration.
  #   provider = var.aws_region_config # this will not work like this=

  tags = {
    Name = var.ec2_name
    Application_Team = var.app_team
    Environment = var.env
  }
} 