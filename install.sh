#!/bin/bash
set -euo pipefail

sudo apt update -y /dev/null 2>&1   # to hide output and error
sudo apt upgrade -y /dev/null 2>&1


if ! command -v git &> /dev/null; then
    sudo apt install git -y 
fi

if ! command -v docker &> /dev/null; then
    sudo apt install docker.io docker-compose -y 
    sudo usermod -aG docker $USER
    sudo systemctl enable docker
    sudo systemctl start docker
    if systemctl is-active --quiet docker; then
      printx "Docker is Running..."
    else
      printx "Docker not Running.... and Exiting..."
      exit 1
    fi
fi

