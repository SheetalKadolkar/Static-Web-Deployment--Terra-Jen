provider aws {
    region = "us-east-1"
}
resource "aws_security_group" "sg_for_static" {
    name = "sg_for_static"
    description = "Allow HTTP and SSH traffic"

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0"]
    }
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0"]
}

    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0"]
        }
  
}
resource "aws_instance" "webserver" {
    ami = "ami-068c0051b15cdb816"
    instance_type = "t3.micro"
    security_groups = [aws_security_group.sg_for_static.name]
    key_name = "web-key"
    vpc_security_group_ids = [aws_security_group.static-web-sg.id]

    user_data = templatefile("${path.module}/user_data.tpl", {
    repo_url = "https://github.com/SheetalKadolkar/Static-Web-Deployment--Terra-Jen.git"
  })

  tags = {
    Name = "Terraform-Static-Web-Server"
  }
}

output "public_ip" {
  value = aws_instance.web_server.public_ip
}

output "website_url" {
  value = "http://${aws_instance.web_server.public_ip}"
}