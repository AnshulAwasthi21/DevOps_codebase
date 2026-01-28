variable "ami_value" {
    description = "This variable takes value for EC2 Instance(s) AMI"
    type = string
}

variable "ec2_type" {
    description = "This variable takes value for EC2 Instance Type"
    type = string
}

variable "ec2_subnet_id" {
    description = "This variable takes value for EC2 Subnet ID"
    type = string
}

variable "ec2_name" {
    description = "This variable takes value for EC2 Name Tag"
    type = string
}

variable "app_team" {
    description = "This variable takes value for Application Team Tag"
    type = string
}

variable "env" {
    description = "This variable takes value for Environment Tag"
    type = string
}