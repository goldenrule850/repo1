#!/bin/bash
# Update system
yum update -y

# Install Apache web server
yum install -y httpd

# Start Apache and enable it on boot
systemctl start httpd
systemctl enable httpd

# Create a simple HTML page
cat > /var/www/html/index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>AWS High Availability Demo</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            text-align: center; 
            margin-top: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container { 
            max-width: 800px; 
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 15px;
            backdrop-filter: blur(10px);
        }
        .status { 
            color: #4ade80; 
            font-size: 28px;
            font-weight: bold;
            margin: 20px 0;
        }
        .instance-info { 
            background: rgba(255, 255, 255, 0.2); 
            padding: 25px; 
            margin: 25px 0; 
            border-radius: 10px;
            text-align: left;
        }
        .instance-info p {
            margin: 10px 0;
            font-size: 16px;
        }
        h1 { font-size: 42px; margin-bottom: 10px; }
        h3 { margin-top: 30px; }
        ul { 
            text-align: left; 
            display: inline-block;
            font-size: 16px;
            line-height: 1.8;
        }
        .emoji { font-size: 48px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="emoji">🚀</div>
        <h1>AWS High Availability Infrastructure</h1>
        <div class="status">✅ Server is Running Successfully</div>
        
        <div class="instance-info">
            <h3>📊 Instance Information</h3>
            <p><strong>Instance ID:</strong> <code>INSTANCE_ID_PLACEHOLDER</code></p>
            <p><strong>Availability Zone:</strong> <code>AZ_PLACEHOLDER</code></p>
            <p><strong>Private IP:</strong> <code>PRIVATE_IP_PLACEHOLDER</code></p>
            <p><strong>Timestamp:</strong> <code>TIME_PLACEHOLDER</code></p>
        </div>
        
        <h3>🏗️ Infrastructure Components</h3>
        <ul>
            <li>✓ Application Load Balancer with Health Checks</li>
            <li>✓ 3 Web Servers across Multiple Availability Zones</li>
            <li>✓ 3 Backup Servers in Private Subnets</li>
            <li>✓ RDS MySQL Database with Multi-AZ Deployment</li>
            <li>✓ NAT Gateways for Secure Private Subnet Internet Access</li>
            <li>✓ Layered Security Groups (ALB, Web, Database)</li>
        </ul>
        
        <p style="margin-top: 30px; font-style: italic; font-size: 14px;">
            This infrastructure demonstrates production-ready AWS architecture<br>
            Built with Terraform | High Availability | Auto-Scaling Ready
        </p>
    </div>
    
    <script>
        // Fetch instance metadata and update placeholders
        fetch('http://169.254.169.254/latest/meta-data/instance-id')
            .then(response => response.text())
            .then(data => {
                document.querySelectorAll('code')[0].textContent = data;
            });
        
        fetch('http://169.254.169.254/latest/meta-data/placement/availability-zone')
            .then(response => response.text())
            .then(data => {
                document.querySelectorAll('code')[1].textContent = data;
            });
        
        fetch('http://169.254.169.254/latest/meta-data/local-ipv4')
            .then(response => response.text())
            .then(data => {
                document.querySelectorAll('code')[2].textContent = data;
            });
        
        document.querySelectorAll('code')[3].textContent = new Date().toLocaleString();
    </script>
</body>
</html>
EOF

# Set correct permissions
chmod 644 /var/www/html/index.html

# Create health check endpoint
echo "OK" > /var/www/html/health

# Restart Apache to ensure everything is loaded
systemctl restart httpd
