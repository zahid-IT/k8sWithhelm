curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/kubectl
kubectl version --client
curl -Lo ./kind https://kind.sigs.k8s.io/dl/latest/kind-linux-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
kind version
sudo mkdir gitclone-repo
cd gitclone-repo/
sudo git clone https://github.com/Umair1012/flask-todo-app
ls -l
docker --v
docker --version 
ls 
cd flask-todo-app/
ls -l
docker build -t flask-todo-app .
docker login 
docker images
docker push zahidbilal/flask-todo-app:latest
docker tag flask-todo-app:latest zahidbilal/flask-todo-app:v1
docker images
docker push zahidbilal/flask-todo-app:v1
ls -l
docker pull zahidbilal/flask-todo-app:v1
docker run -d   --name flask-todo   -p 80:5000   zahidbilal/flask-todo-app:v1
docker ps
cd ..
clear
sudo apt update && sudo apt upgrade -y
sudo apt install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
newgrp docker
