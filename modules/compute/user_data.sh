#!/bin/bash
set -euxo pipefail

dnf install -y nginx

HOST_NAME=$(hostname)

cat > /usr/share/nginx/html/index.html <<EOF
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<title>Terraform Cloud Project</title>
<style>
body {
  font-family: Arial, sans-serif;
  background: #f1f5f9;
  text-align: center;
  padding: 80px 20px;
}
.container {
  background: white;
  padding: 40px;
  border-radius: 15px;
  max-width: 700px;
  margin: auto;
}
h1 { color: #7c3aed; }
.status { color: green; }
.host {
  background: #eef2ff;
  padding: 15px;
  border-radius: 8px;
}
</style>
</head>
<body>
<div class="container">
<h1>Terraform Cloud Project</h1>
<h2>Infrastructure Cloud avec CI/CD</h2>
<p class="status">Application operationnelle</p>
<div class="host">
<strong>Instance Hostname</strong>
<p>$HOST_NAME</p>
</div>
<p>AWS | Terraform | Nginx | Auto Scaling</p>
<p>Projet Cloud5</p>
</div>
</body>
</html>
EOF

systemctl enable --now nginx
