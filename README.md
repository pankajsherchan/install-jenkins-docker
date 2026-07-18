# Install Jenkins with Docker

Run Jenkins locally with Docker Compose. The custom Jenkins image includes:

- Jenkins LTS with Java 21
- Docker CLI, Buildx, and Compose
- AWS CLI v2
- Terraform

> This setup uses Docker-in-Docker in privileged mode. Use it for local learning, not production.

## Requirements

- Docker Desktop or Docker Engine
- Docker Compose

## Setup

1. Clone the repository:

   ```bash
   git clone https://github.com/pankajsherchan/install-jenkins-docker.git
   cd install-jenkins-docker
   ```

2. Build and start Jenkins:

   ```bash
   docker compose up --detach --build
   ```

3. Get the initial administrator password:

   ```bash
   docker compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
   ```

4. Open [http://localhost:9090](http://localhost:9090) and complete the setup wizard.

To use another port:

```bash
JENKINS_HTTP_PORT=9091 docker compose up --detach
```

## Verify the tools

```bash
docker compose exec jenkins docker version
docker compose exec jenkins docker buildx version
docker compose exec jenkins aws --version
docker compose exec jenkins terraform version
```

## Stop Jenkins

Stop the containers and keep your Jenkins data:

```bash
docker compose down
```

Stop the containers and delete all Jenkins data:

```bash
docker compose down --volumes
```

## License

[MIT](LICENSE) © 2026 Pankaj Sherchan
