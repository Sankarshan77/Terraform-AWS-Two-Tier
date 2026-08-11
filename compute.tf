resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash

              dnf update -y
              dnf install -y httpd

              systemctl enable httpd
              systemctl start httpd

              cat > /var/www/html/index.html <<'HTML'
              <!DOCTYPE html>
              <html>
              <head>
                  <title>Terraform Two-Tier Architecture</title>
                  <style>
                      * {
                          box-sizing: border-box;
                      }

                      body {
                          margin: 0;
                          min-height: 100vh;
                          display: flex;
                          align-items: center;
                          justify-content: center;
                          font-family: Arial, sans-serif;
                          background:
                              radial-gradient(circle at top left, #1e3a8a, transparent 40%),
                              #020617;
                          color: white;
                      }

                      .card {
                          width: 90%;
                          max-width: 700px;
                          padding: 50px;
                          border-radius: 24px;
                          background: rgba(15, 23, 42, 0.85);
                          border: 1px solid rgba(255,255,255,0.1);
                          box-shadow: 0 25px 80px rgba(0,0,0,0.5);
                          text-align: center;
                      }

                      .status {
                          display: inline-block;
                          padding: 8px 18px;
                          border-radius: 999px;
                          background: rgba(34,197,94,0.15);
                          color: #4ade80;
                          margin-bottom: 20px;
                          font-weight: bold;
                      }

                      h1 {
                          font-size: 42px;
                          margin: 10px 0;
                      }

                      .highlight {
                          color: #38bdf8;
                      }

                      p {
                          color: #94a3b8;
                          font-size: 18px;
                          line-height: 1.7;
                      }

                      .architecture {
                          margin-top: 30px;
                          padding: 20px;
                          background: rgba(30,41,59,0.7);
                          border-radius: 16px;
                      }

                      .architecture div {
                          margin: 8px;
                      }

                      .footer {
                          margin-top: 30px;
                          font-size: 14px;
                          color: #64748b;
                      }
                  </style>
              </head>

              <body>
                  <div class="card">

                      <div class="status">
                          ● INFRASTRUCTURE ONLINE
                      </div>

                      <h1>
                          Terraform
                          <span class="highlight">Two-Tier</span>
                      </h1>

                      <p>
                          This web server was provisioned automatically
                          using Infrastructure as Code.
                      </p>

                      <div class="architecture">
                          <div>🌐 Internet</div>
                          <div>↓</div>
                          <div>🚪 Internet Gateway</div>
                          <div>↓</div>
                          <div>🖥️ Public EC2 Web Server</div>
                          <div>↓</div>
                          <div>🔒 Private Database Server</div>
                      </div>

                      <div class="footer">
                          AWS ap-south-1 · Managed by Terraform
                      </div>

                  </div>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "terraform-web-server"
    Tier = "Web"
  }
}

resource "aws_instance" "db" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.db.id]

  tags = {
    Name = "terraform-db-server"
    Tier = "Database"
  }
}