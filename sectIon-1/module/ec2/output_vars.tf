output "ec2_public_ip" {
    description = "This variable take AWS Ec2 public IP and pass in the console"
    value = aws_instance.ec2_instance.public_ip
}

output "ec2_inst_id" {
    description = "This variable take AWS Ec2 Instance ID and pass in the console"
    value = aws_instance.ec2_instance.id  
}

output "ec2_ami_used" {
    description = "This variable take AWS Ec2 AMI used and pass in the console"
    value = aws_instance.ec2_instance.ami  
}

output "ec2_ami_fetched" {
    description = "This variable take AWS Ec2 AMI fetched and pass in the console"
    value = data.aws_ami.ubuntu.id
}