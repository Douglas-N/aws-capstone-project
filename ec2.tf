# ec2.tf - Criação da instância EC2 WordPress

resource "aws_instance" "wordpress" {
  ami                    = "ami-02373b999c076305d"  # Amazon Linux 2 válido em us-west-2
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.wordpress_sg.id]

  # Script de inicialização da instância
  user_data = <<-EOF
#!/bin/bash
# Atualiza pacotes
yum update -y

# Instala Apache, PHP e MySQL
yum install -y httpd php php-mysqlnd mariadb-server

# Inicializa e habilita serviços
systemctl start httpd
systemctl enable httpd

systemctl start mariadb
systemctl enable mariadb

# Configura banco de dados WordPress
mysql -e "CREATE DATABASE wordpress;"
mysql -e "CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'wppassword';"
mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

# Instala WordPress
cd /var/www/html
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
cp -r wordpress/* .
chown -R apache:apache /var/www/html

# Reinicia Apache
systemctl restart httpd
EOF

  tags = {
    Name = "wordpress-server"
  }
}
