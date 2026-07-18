.PHONY: validate build up down logs password tools clean

validate:
	docker compose config --quiet

build:
	docker compose build --pull

up:
	docker compose up --detach --build

down:
	docker compose down --remove-orphans

logs:
	docker compose logs --follow jenkins

password:
	docker compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword

tools:
	docker compose exec jenkins sh -c 'docker version && docker buildx version && aws --version && terraform version'

clean:
	docker compose down --volumes --remove-orphans
