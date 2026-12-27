resource "aws_launch_template" "web_template" {
  name_prefix   = "three-tier-web-"
  image_id      = "ami-0960c2f9139091f16"
  instance_type = "t2.micro"
  key_name      = "web hosting"

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = base64encode(<<-EOF
#!/bin/bash
dnf install -y httpd

cat > /etc/httpd/conf.d/app-proxy.conf <<'APACHE'
<VirtualHost *:80>
    ProxyPreserveHost On
    ProxyPass / http://${aws_instance.app_server.private_ip}:8080/
    ProxyPassReverse / http://${aws_instance.app_server.private_ip}:8080/
</VirtualHost>
APACHE

systemctl enable httpd
systemctl restart httpd
EOF
  )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "Three-Tier-Web-Server"
    }
  }
}