# Symfony Microservice Template

A starter project for standalone Symfony 8.2 microservices. It comes with PHP 8.5, Nginx, and PostgreSQL in Docker, plus PHPUnit, PHPStan, PHP CS Fixer, and Rector.

## Installation guide

1. Install Docker with Compose and Make, then clone this repository.
2. Run the commands below from the project directory. Replace `my-service` and `app-network` with your service and network names. If the external network already exists, skip the first command.

   ```sh
   docker network create app-network
   ./init.sh my-service app-network
   make init
   ```

3. Check that the app is running.

   ```sh
   make verify
   ```

4. Run code-quality checks.

   ```sh
   make cq
   ```

## Usage guide

- `make console` opens a shell in the app container.
- `make logs` follows the container logs.
- `make test` runs PHPUnit.
- `make cq` runs linting, tests, and static analysis.
- `make fix` fixes the code style.

## Found a bug?

Open an issue or send a pull request.
