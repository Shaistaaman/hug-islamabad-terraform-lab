# Dynamically fetch the latest Ubuntu 22.04 LTS AMI in the chosen region
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "app" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    cat <<HTML > /var/www/html/index.html
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8" />
      <meta name="viewport" content="width=device-width, initial-scale=1.0" />
      <title>HUG Islamabad - Terraform Lab</title>
      <style>
        body {
          font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
          background: #0f172a;
          color: #f8fafc;
          display: flex;
          align-items: center;
          justify-content: center;
          min-height: 100vh;
          margin: 0;
        }
        .card {
          background: #1e293b;
          border: 1px solid #334155;
          border-radius: 16px;
          padding: 40px 48px;
          text-align: center;
          max-width: 520px;
          box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }
        h1 { color: #a855f7; margin-bottom: 12px; }
        p { color: #cbd5e1; line-height: 1.6; }
        code {
          background: #0f172a;
          padding: 4px 8px;
          border-radius: 6px;
          color: #38bdf8;
        }
      </style>
    </head>
    <body>
      <div class="card">
        <h1>Hello HashiCorp Islamabad!</h1>
        <p>This web server was provisioned automatically on AWS using <strong>Terraform</strong> — zero manual console clicks!</p>
        <p><code>terraform init &rarr; plan &rarr; apply</code></p>
      </div>
    </body>
    </html>
    HTML
    systemctl enable nginx
    systemctl restart nginx
  EOF

  tags = {
    Name    = var.project_name
    Event   = "HashiCorp User Group Islamabad"
    Managed = "Terraform"
  }
}
