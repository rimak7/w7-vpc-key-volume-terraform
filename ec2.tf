//ec2 instance code
resource "aws_instance" "server" {
  ami           = "ami-045269a1f5c90a6a0" //amazon linux 2 ami
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public1.id
  security_groups = [ aws_security_group.web_sg.id ] //reference security group by name
  key_name      = aws_key_pair.key1.key_name //reference key pair
  user_data = file("setup.sh") //script to run on instance at launch

  tags = {
    Name = "utc-ec2-instance"
    env = "Dev"
    app-name = "utc"
    Team = "wdp"
    created-by = "Armande"
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp2"
    delete_on_termination = true
  }

  #security group association
 // vpc_security_group_ids = [aws_security_group.sg-allow-http.id]

  //depends_on = [ aws_internet_gateway.gw ] #dependancy
}
//ebs volume creation
resource "aws_ebs_volume" "vol1" {
  availability_zone = "us-east-1a"
  size              = 20
  tags = {
    Name = "utc-ebs-volume"
  }
  }
  resource "aws_volume_attachment" "naatt" {
    instance_id = aws_instance.server.id
    volume_id   = aws_ebs_volume.vol1.id
    device_name = "/dev/sdb"    
  }
  

