#!/bin/bash
sudo amazon-linux-extras install -y nginx1
sudo service nginx start
sudo systemctl enable nginx
sudo cat > /usr/share/nginx/html/index.html << 'WEBSITE'
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>${project} - ${env}</title>
</head>
<body style="margin:0;height:100vh;display:flex;align-items:center;justify-content:center;background:linear-gradient(135deg,#1F778D,#0B2E3A);font-family:Arial,sans-serif;color:#fff;text-align:center">
  <div>
    <h1 style="font-size:90px;margin:0">${project} - ${env}</h1>
    <p style="font-size:26px;opacity:.85">Infrastructure déployée avec Terraform par Hamza 🚀</p>
    <p style="font-size:16px;opacity:.6">HEH, Infrastructures programmables</p>
  </div>
</body>
</html>
WEBSITE