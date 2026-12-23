# AWS EC2, Nginx and DNS Deployment

## Project Overview

Deployed an Nginx web server on an AWS EC2 instance and configured a custom domain using Cloudflare DNS.

## Technologies Used

- AWS EC2
- Amazon Linux 2023
- Nginx
- Cloudflare DNS
- SSH

## Deployment Steps

1. Launched an AWS EC2 instance using Amazon Linux 2023.
2. Configured security group rules for SSH and HTTP.
3. Connected to the EC2 instance using SSH.
4. Installed and started the Nginx web server.
5. Configured a DNS A record in Cloudflare.
6. Pointed my custom domain to the EC2 public IP address.

## Skills Demonstrated

- Cloud infrastructure provisioning
- Linux server administration
- SSH remote access
- Security group configuration
- Web server deployment
- DNS configuration

## Commands Used

### SSH Key Permissions

```bash
chmod 400 my-first-ec2-key.pem
```

### Install and Configure Nginx

```bash
sudo yum install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx
```

## Network Configuration

- SSH (port 22): Restricted to my IP address.
- HTTP (port 80): Allowed public access.
- DNS A record: Mapped my domain to the EC2 public IPv4 address.
- Cloudflare proxy status: DNS only.

## Challenges and Solutions

During deployment, I encountered an SSH hostname resolution error caused by an incorrect hostname. I resolved this by using the correct SSH connection command from the AWS console.

## What I Learnt

- How to provision and configure an EC2 instance.
- How to connect to a remote Linux server using SSH.
- How to install, enable and start a web server.
- How security groups control network traffic.
- How DNS A records map domain names to IP addresses.
- How to troubleshoot SSH connection errors.
- How DNS, HTTP and cloud infrastructure work together.

## Project Evidence
Screenshots demonstrating the successful deployment can be found in the [screenshots folder](screenshots/).

## Project Evidence

