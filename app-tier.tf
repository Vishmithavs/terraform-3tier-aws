resource "aws_instance" "app_server" {
  ami                    = "ami-0960c2f9139091f16"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_1.id
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  user_data = <<-EOF
    #!/bin/bash

    mkdir -p /opt/app

    echo "<h1>Three Tier Application - App Server</h1>" > /opt/app/index.html

    cat > /etc/systemd/system/app-server.service <<'SERVICE'
    [Unit]
    Description=Three Tier Python App Server
    After=network.target

    [Service]
    WorkingDirectory=/opt/app
    ExecStart=/usr/bin/python3 -m http.server 8080
    Restart=always

    [Install]
    WantedBy=multi-user.target
    SERVICE

    systemctl daemon-reload
    systemctl enable --now app-server
  EOF

  tags = {
    Name = "Three-Tier-App-Server"
  }
}