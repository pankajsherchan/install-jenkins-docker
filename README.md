# Install Jenkins with Docker

A reproducible local Jenkins environment for practicing container-based CI/CD workflows. The custom Jenkins image includes the Docker CLI, Docker Buildx, Docker Compose, AWS CLI v2, and Terraform.

Built and maintained by **Pankaj Sherchan** as a hands-on DevOps portfolio project.

> [!IMPORTANT]
> This lab runs Docker-in-Docker in privileged mode. It is intended for local learning and experimentation, not for hosting a public or production Jenkins controller.

## What this project demonstrates

- Extending the Jenkins LTS image with common DevOps tooling
- Running an isolated Docker daemon for Jenkins jobs
- Protecting the Docker API with automatically generated TLS certificates
- Persisting Jenkins configuration and job data across restarts
- Supporting both AMD64 and ARM64 hosts, including Apple silicon
- Validating infrastructure configuration in GitHub Actions

## Architecture

```mermaid
flowchart LR
    Browser[Local browser] -->|localhost:9090| Jenkins[Jenkins LTS controller]
    Jenkins -->|TLS on port 2376| Docker[Docker-in-Docker daemon]
    Jenkins --> JenkinsData[(Jenkins data volume)]
    Docker --> JenkinsData
    Jenkins --> DockerCerts[(Docker TLS certificates)]
    Docker --> DockerCerts
```

The Docker daemon is reachable only from the internal Compose network. Its API port is not published to the host.

## Tooling included

| Tool | Purpose |
| --- | --- |
| Jenkins LTS with Java 21 | CI/CD controller |
| Docker CLI and Buildx | Build and manage container images |
| Docker Compose | Run multi-container workflows from Jenkins |
| AWS CLI v2 | Automate AWS operations |
| Terraform | Provision infrastructure as code |

## Prerequisites

- Docker Desktop or Docker Engine with the Compose plugin
- At least 4 GB of memory available to Docker
- `make` is optional; equivalent Docker Compose commands are shown below

## Quick start

1. Build and start the lab:

   ```bash
   docker compose up --detach --build
   ```

2. Check container health:

   ```bash
   docker compose ps
   ```

3. Retrieve the one-time Jenkins administrator password:

   ```bash
   docker compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
   ```

4. Open [http://localhost:9090](http://localhost:9090) and complete the Jenkins setup wizard.

To use a different host port:

```bash
JENKINS_HTTP_PORT=8080 docker compose up --detach
```

## Verify the installed tools

After Jenkins is running, verify the command-line tools inside the controller:

```bash
docker compose exec jenkins docker version
docker compose exec jenkins docker buildx version
docker compose exec jenkins aws --version
docker compose exec jenkins terraform version
```

The Docker client reports both client and server details when the TLS connection to the Docker-in-Docker service is working.

## Common commands

```bash
make validate   # Validate the Compose configuration
make build      # Build the custom Jenkins image
make up         # Start the lab
make logs       # Follow Jenkins logs
make password   # Print the initial administrator password
make tools      # Display installed tool versions
make down       # Stop the lab and retain data
make clean      # Stop the lab and delete its volumes
```

## Security and design choices

- Docker-in-Docker requires `privileged: true`; use this only on a trusted development machine.
- The Docker daemon uses mutual TLS and is not exposed through a host port.
- Jenkins data is stored in a named Docker volume instead of the repository.
- No AWS credentials, Jenkins secrets, or Terraform state files belong in source control.
- The Jenkins inbound-agent port is not published. Agents can be added deliberately when a pipeline requires them.

## Troubleshooting

### Jenkins is still starting

Inspect its status and logs:

```bash
docker compose ps
docker compose logs --follow jenkins
```

### Port 9090 is already in use

Select another port through `JENKINS_HTTP_PORT`, for example:

```bash
JENKINS_HTTP_PORT=9091 docker compose up --detach
```

### Reset the lab

This permanently deletes Jenkins jobs, plugins, and local configuration stored in the lab volumes:

```bash
docker compose down --volumes --remove-orphans
```

## Roadmap

- Add Jenkins Configuration as Code
- Add a sample application and declarative `Jenkinsfile`
- Build, scan, and publish a sample container image
- Demonstrate an infrastructure deployment with Terraform

## References

- [Jenkins documentation: Docker installation](https://www.jenkins.io/doc/book/installing/docker/)
- [Docker-in-Docker image documentation](https://hub.docker.com/_/docker)
- [Terraform installation documentation](https://developer.hashicorp.com/terraform/install)
- [AWS CLI installation documentation](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

## License

This project is available under the [MIT License](LICENSE).
