module "ec2" {
    source = "./modules/ec2"
    provider = aws.west-1
    ec2_name     = "my_tf_ec2_instance"
    app_team     = "DevOps"
    env          = "Development"
}

