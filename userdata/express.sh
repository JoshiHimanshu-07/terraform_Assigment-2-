#!/bin/bash
sudo apt update -y

curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

sudo npm install -g pm2

mkdir /home/ubuntu/express-app
chown -R ubuntu:ubuntu /home/ubuntu
