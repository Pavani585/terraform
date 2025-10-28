variable  "ami_id" {
    type = string
    default   = "ami-"
}

variable "instance-type" {
    type = string
    default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default =  {
        Name = "terraform-demo"
        Terraform = "true"
        Project = "joindevops"
        Environment = "dev"

    }
}
variable "sg_name" {
    type = string
    default = "allow-all"
    # optional to inform default security name
    description = "Security Group Name to atatch to EC2 instance"

}

variable "cidr" {
    type = list
    default = [0.0.0.0/0"]
    }
  }  



    


  




    
    
      
    
      
    
