resource "aws_instance" "wordpress" {
  ami                    = "ami-02373b999c076305d"  # Amazon Linux 2 us-west-2
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.wordpress_sg.id]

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
    mysql -e "CREATE USER 'wpuser'@'localh
