resource "aws_instance" "terraform" {
    ami = "ami-077b630ef539aa0b5"
    instance_type =  "t3.micro"
    vpc_security_group_ids = [aws_security_group.Ter1.id]
    tags = {
        Name = "Terraform1"
    Terraform1 = "true"
    }
} 

resource  "aws_security_group" "Ter1"  {
   name  =  "Ter1"

egress {
    from_port   = 0 # from port 0 to  to port 0 means all ports
    to_port    = 0
    protocol   = "-1"  # -1 means all protocols
    cidr_blocks  = ["0.0.0.0/0"] # internet
}

ingress {
    from_port     = 0 # from por 0 to to port 0 means all ports
    to_port       = 0
    protocol      = "-1" # means all protocols
    cidr_blocks   = ["0.0.0.0/0"] # internet
}

tags = {
    Name = "Ter1"
}

}