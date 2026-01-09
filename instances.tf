resource "aws_instance" "ubuntu_instance" {
  ami                    = "ami-0c7217cdde317cfec"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.tst2_sbnt_public.id
  vpc_security_group_ids = [aws_security_group.allow_http.id]
  user_data              = <<-EOF
    #!/bin/bash
      sudo apt-get update
      sudo apt-get install -y nginx
      sudo systemctl start nginx
      sudo systemctl enable nginx
EOF
}
