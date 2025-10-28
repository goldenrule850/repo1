# Get latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Primary Web Servers (Public Subnets)
resource "aws_instance" "web_server" {
  count                  = 3
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[count.index].id
  vpc_security_group_ids = [aws_security_group.web.id]
  user_data              = file("${path.module}/user_data.sh")

  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-web-${count.index + 1}"
    Type = "WebServer"
  }
}

# Backup Web Servers (Private Subnets)
resource "aws_instance" "backup_server" {
  count                  = 3
  ami                    = data.aws_ami.amazon_linux_2.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[count.index].id
  vpc_security_group_ids = [aws_security_group.web.id]
  user_data              = file("${path.module}/user_data.sh")

  tags = {
    Name = "${var.project_name}-backup-${count.index + 1}"
    Type = "BackupServer"
  }
}

# Attach Primary Web Servers to Target Group
resource "aws_lb_target_group_attachment" "web_server" {
  count            = 3
  target_group_arn = aws_lb_target_group.web.arn
  target_id        = aws_instance.web_server[count.index].id
  port             = 80
}
