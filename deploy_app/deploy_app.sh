#!/bin/bash

<< task
to deploya a django app and handle code for errors
task

code_clone() {
	echo "cloning the django notes app"
	git clone https://github.com/shantaveerkhyalap/django-notes-app.git
}

#required libraries..!

install_requirements() {
	echo "installing requirements"
	sudo apt-get install docker.io nginx  docker-compose -y
}

#to restartes the services, this will reastartes whnen the system restarts..
# if something permission denies occures then do..

required_restarts() {
	#sudo chown $USER /var/run/docker.sock or #sudo usermod -aG docker $USER
	#sudo systemctl enable nginx
	#sudo systemctl enable docker
	sudo systemctl restart docker
}

# when the port already allocated error arises do docker compose instead codker run -d - <ports>
deploy() {
	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
	#docker-compose up -d
}

echo "**********deployment started***********"
# if any error occured on the code clone then do error handling using, and go into teh django-notes-app
if ! code_clone; then
	echo "the code directory already exists..!"
	cd django-notes-app
fi


if ! install_requirements; then
	echo "installation failed..!"
	exit 1
fi 

if ! required_restarts; then 
	echo "system fault identified..!"
	exit 1
fi

if ! deploy; then
	echo "deploymeny failed, mailing the admin"
	exit 1
fi

echo "**********deployment done***********"


