#!/bin/bash
# Exit script if any command fails
set -e
echo "Updating system packages..."
sudo apt update
echo "Installing Fontconfig and OpenJDK 21..."
sudo apt install -y fontconfig openjdk-21-jre
echo "Checking Java version..."
java -version
echo "Adding Jenkins repository key..."
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "Adding Jenkins repository..."
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable
binary/" | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
echo "Updating package list again..."
sudo apt update
echo "Installing Jenkins..."
sudo apt install -y jenkins
echo "Starting Jenkins service..."
sudo systemctl start jenkins
echo "Enabling Jenkins to start on boot..."
sudo systemctl enable jenkins
echo "Checking Jenkins status..."
sudo systemctl status jenkins
echo "Jenkins installation completed!"
