
resource "aws_instance" "wordpress" {
  ami                    = "ami-02373b999c076305d"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.public_subnet_1.id
  vpc_security_group_ids = [aws_security_group.wordpress_sg.id]

  depends_on = [
    aws_route_table_association.public_1
  ]

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOF
    #!/bin/bash
    set -euo pipefail

    # Install application dependencies
    yum update -y
    yum install -y httpd php php-mysqlnd mariadb-server wget openssl tar

    systemctl enable --now httpd
    systemctl enable --now mariadb

    # Generate database credentials locally
    DB_PASSWORD=$(openssl rand -hex 24)

    mysql <<SQL
    CREATE DATABASE wordpress;
    CREATE USER 'wpuser'@'localhost' IDENTIFIED BY '$DB_PASSWORD';
    GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';
    FLUSH PRIVILEGES;
    SQL

    # Download and configure WordPress
    cd /tmp
    wget https://wordpress.org/latest.tar.gz
    tar -xzf latest.tar.gz
    cp -r wordpress/. /var/www/html/

    cd /var/www/html
    cp wp-config-sample.php wp-config.php

    sed -i "s/database_name_here/wordpress/" wp-config.php
    sed -i "s/username_here/wpuser/" wp-config.php
    sed -i "s/password_here/$DB_PASSWORD/" wp-config.php

    # Generate WordPress authentication salts
    for i in $(seq 1 8); do
      sed -i "0,/put your unique phrase here/s//$(openssl rand -hex 32)/" wp-config.php
    done

    chown root:apache wp-config.php
    chmod 640 wp-config.php

    systemctl restart httpd
  EOF

  tags = {
    Name = "wordpress-server"
  }
}

# Reinicia Apache
systemctl restart httpd
EOF

  tags = {
    Name = "wordpress-server"
  }
}
