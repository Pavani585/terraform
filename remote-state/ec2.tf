resource  "aws_instance"  "terraform" {
    ami =  "ami-07860a2d7eb515d9a"
    instance_type  =  "t3.micro"
    vpc_security_group_ids = [aws_security_group.pav-sec.id]
    tags = {
        Name = Terraform1
        Terarform = true
    }
}

  resource "aws_security_group" "pav-sec" {
     name = "pav-sec"
     
     egress {
      from_port          = 0 # from port 0 to means all ports
      to_port          = 0
      protocol       = "-1"  # -1 means all protocols
      cidr_blocks    = ["0.0.0.0/0"]  # internet

  }

  ingress {
    from_port     = 0 # from port 0 to means all ports
    to_port      = 0
    protocol    = "-1"  #-1 means all ports
    cidr_blocks  = ["0.0.0.0/0"]  # internet

  }

  tags = {
    Name = "pav-sec"
  }
  }
     