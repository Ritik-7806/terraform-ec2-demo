resource "aws_key_pair" "pair_key"{
    key_name = "terra-key-pair"
    public_key = file("C:/Users/ADMIN/Desktop/terraform/terrafrom-practice/terra-key.pub")
}

resource "aws_default_vpc" "vpc_default"{

}

resource "aws_security_group" "terra_security"{
    name= "sec-group"
    description = "jai ho"
    vpc_id = aws_default_vpc.vpc_default.id          #interpolation

    #incoming
    ingress{
        description = "used for ssh"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    #outgoing
    egress{
        description = "used for outgoing requests "
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "my_instance"{
    ami = "ami-05d2d839d4f73aafb"
    instance_type = "t3.micro"
    key_name = aws_key_pair.pair_key.key_name
    security_groups = [aws_security_group.terra_security.name]
    tags = {
        Name = "my-demo-terra-ec2"
    }
}