resource "aws_instance" "wordpress" {
  ami                    = "ami-0c1c30571d2dae5c9" # Amazon Linux 2 (UK - eu-west-2)
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.wordpress_sg.id]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd php php-mysqlnd mariadb-server

    systemctl start httpd
    systemctl enable httpd

    systemctl start mariadb
    systemctl enable mariadb

    mysql -e "CREATE DATABASE wordpress;"
    mysql -e "CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'wppassword';"
    mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';"
    mysql -e "FLUSH PRIVILEGES;"

    cd /var/www/html
    wget https://wordpress.org/latest.tar.gz
    tar -xzf latest.tar.gz
    cp -r wordpress/* .
    chown -R apache:apache /var/www/html

    systemctl restart httpd
  EOF

  tags = {
    Name = "wordpress-server"
  }
}
