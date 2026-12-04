#!/bin/bash

exec > /var/log/user-data.log 2>&1

# Update Ubuntuu
apt update -y

# Install Git
apt install git -y

# Install Node.js
apt install nodejs -y

# Install npm
apt install npm -y

# Install PM2
npm install -g pm2

# Clone repository
git clone https://github.com/Vishwas-Dev/AWS-Project.git /home/ubuntu/project

# Navigate to project
cd /home/ubuntu/project || exit 1

# Install dependencies
npm install

# Start application
pm2 start index.js

pm2 save
