#!/bin/bash

dnf update -y

dnf install -y docker git

systemctl enable docker
systemctl start docker

usermod -aG docker ec2-user

docker run -d \
--name nginx \
-p 80:80 \
nginx:latest