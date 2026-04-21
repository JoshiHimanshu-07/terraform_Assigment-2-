#!/bin/bash
sudo apt update -y
sudo apt install python3 python3-pip -y

pip3 install flask

mkdir /home/ubuntu/flask-app
chown -R ubuntu:ubuntu /home/ubuntu

# You will upload code later