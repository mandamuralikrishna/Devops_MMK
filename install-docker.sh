#! /bin/bash
#check whether roor user or not
R="\e[31m"
N="\e[0m"
yum update -y
yum install -y docker
systemctl start docker
systemctl enable docker
usermod -aG docker ec2-user
echo -e "$R Logout and Login again $N"