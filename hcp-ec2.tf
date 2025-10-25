resource "aws_instance" "hcp-ec2-pr" {
    ami = "ami-00111452cb3c5dda0"
    instance_type = "t2.micro"

    tags = {
      Name = "HCF_EC2_Public_registry"
      Owner = "Bhavin"
    }
}

resource "aws_security_group" "test-sg" {
  name = var.sg_name
  depends_on = [ aws_instance.hcp-ec2-pr ]
}

output "sg_id" {
  value = aws_security_group.test-sg.id
}
# Here, This will be push into git repo.
# The HashiCorp Cloud Plateform HCP will fetch this latest code from git repo and auto plan and apply.

# But, This much is not enough to create resource usig git.
# HCP will required AWS credentials bcz HCP is cloud SaaS Service.
# Thatsfor HCP is diff from terraform server where installed TF.

# You have to add variables in HCP Terraform.

# Variables may be like variable.tf, *auto.tfvars files for basic variables like ec2 instance type , tags.

# But for sensitive values like passwd, secrets, A better way is use environmet variables.
