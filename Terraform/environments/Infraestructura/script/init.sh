#!/bin/bash

sudo dnf update -y
sudo dnf upgrade -y

sudo dnf install -y httpd
sudo systemctl enable httpd
sudo systemctl start httpd

sudo tee /var/www/html/index.html > /dev/null <<EOF
<!DOCTYPE html>
<html>
<head>
  <title>Infraestructura Apache</title>
  <style>
    body {background-color : lightblue; }
    h1 { color: white; }
    h2 { color: white; }
  </style>
</head>
<body>
  <h1>Servidor Apache</h1>
  <br>
  <h2>Nombres y Rut</h2><br>
  <ul> 
    <li>Matias Araya , 21.780.319-5</li>
    <li>Brandon Figueroa, 21.780.319-5</li>
    <li>Oscar Neira, 21.655.377-2</li>
  </ul>
</body>
</html>
EOF
