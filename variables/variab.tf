variable "ami_id" {
    type = string
    default  =  "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t3.micro"

}
variable "ec2_tags" {
default = {
    Name = "terraform-demo"
    Terraform = "true"
    Project = "joindevops"
    Environment = "dev"
}

}