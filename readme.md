# Flask + Express Deployment on AWS EC2 using Terraform

## Project Overview

This project demonstrates how to deploy a **Flask backend** and an **Express frontend** on **two separate AWS EC2 instances** using **Terraform (Infrastructure as Code)**.

It follows a microservices-style architecture where:

* Flask acts as the backend API
* Express acts as the frontend consuming the API

---

## Architecture

---
            ┌────────────────────┐
            │   Express (EC2)    │
            │   Port: 3000       │
            └─────────┬──────────┘
                      │ API Calls
                      ▼
            ┌────────────────────┐
            │    Flask (EC2)     │
            │    Port: 5000      │
            └────────────────────┘

---

## Technologies Used

* AWS EC2
* Terraform
* Flask (Python)
* Express.js (Node.js)
* Linux (Ubuntu)
* PM2 (Process Manager)

---

## Project Structure

---
project/
│── main.tf
│── variables.tf
│── outputs.tf
│── flask_user_data.sh
│── express_user_data.sh
│── terraform.tfvars (ignored)
│── .gitignore

---

## Prerequisites

* AWS Account
* IAM User with programmatic access
* AWS CLI configured (`aws configure`)
* Terraform installed
* SSH key pair (`.pem` file)

---

## Terraform Configuration

### 1. Initialize Terraform

---
bash
terraform init

---

### 2. Apply Configuration

---
bash
terraform apply

This will:

* Create 2 EC2 instances
* Configure security groups
* Run user data scripts

---

### 3. Outputs

After deployment, Terraform will output:

* Flask Public IP
* Express Public IP

---

## Backend Setup (Flask EC2)

### Connect to instance

---
bash
ssh -i your-key.pem ubuntu@ flask-ip

---

### Run Flask app

---
bash
cd flask-app
pip3 install -r requirements.txt
python3 app.py

### Important Configuration

---
python
app.run(host="0.0.0.0", port=5000)

---

## Frontend Setup (Express EC2)

Connect to instance

---
bash
ssh -i your-key.pem ubuntu@ express-ip

### Run Express app

---
bash
cd express-app
npm install
pm2 start app.js

---

## Connect Frontend to Backend

Update your Express app:

---
javascript
const BACKEND_URL = "http:// flask-ip :5000";

---

## Access Applications

* Flask API → `http://<flask-ip>:5000`
* Express App → `http://<express-ip>:3000`

---

## Security Configuration

Security group allows:

* Port 22 → SSH
* Port 3000 → Express
* Port 5000 → Flask

---

## .gitignore

Sensitive files excluded:

---
.terraform/
*.tfstate
*.tfvars
*.pem

---

## Common Issues

* Flask running on `127.0.0.1` instead of `0.0.0.0`
* Ports not opened in security group
* Incorrect key pair permissions
* Backend URL not updated in Express

---

## Key Features

* Infrastructure as Code using Terraform
* Two-tier architecture (Frontend + Backend)
* Automated EC2 provisioning
* Scalable and modular setup

---

## Future Improvements

* Add NGINX reverse proxy
* Use Application Load Balancer (ALB)
* Dockerize applications
* Deploy using Kubernetes (EKS)
