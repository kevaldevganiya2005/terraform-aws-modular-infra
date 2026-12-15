#key-pair (login)
resource "aws_key_pair" "my_key" {
  key_name = "${var.env}-terra-key-ec2"
  public_key = file("terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}

#vpc & security group

resource "aws_default_vpc" "default" {
  
}

resource "aws_security_group" "my_security_group" {
  name = "${var.env}-infra-app-sg"
  description = "Allow http and ssh"
  vpc_id = aws_default_vpc.default.id        #interpolation

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1" #all type access
    cidr_blocks = ["0.0.0.0/0"]
  }
}

#instance

resource "aws_instance" "my_instance" {
    count = var.instance_count
    depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ]
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.name]
    ami = var.ami_id
    instance_type = var.instance_type

    root_block_device {
      volume_size = var.env == "prd" ? 10 : 8
      volume_type = "gp3"
    }

    tags = {
      Name = "${var.env}-infra-app-server"
      Environment = var.env
    }
  
}

#state management 

# resource "aws_instance" "my_new_instance" {
#   ami = "unknown"
#   instance_type = "unknown"
# }
