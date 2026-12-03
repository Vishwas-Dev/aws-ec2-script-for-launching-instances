
#!/bin/bash

exec > /var/log/user-data.log 2>&1

# Update Ubuntu
apt update -y

# Install required packages
apt install -y git nodejs npm

# Install PM2 globally
npm install -g pm2

# Clone repository
git clone https://github.com/Vishwas-Dev/AWS-Project.git /home/ubuntu/project

# Navigate to project
cd /home/ubuntu/project || exit 1

# Install dependencies
npm install

# Start Node.js application
pm2 start index.js

# Save PM2 process list
pm2 save
