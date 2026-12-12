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

3. Check that the app is running at `http://localhost:8080/api/health`.

   ```sh
   curl --fail-with-body http://localhost:8080/api/health
   ```

## Usage guide

- `make console` opens a shell in the app container.
- `make logs` follows the container logs.
- `make test` runs PHPUnit.
- `make cq` runs linting, tests, and static analysis.

## Make it your own

Add your endpoints in `src/Controller/` and your tests in `tests/`. You can remove `init.sh` after setting the service and network names.

## Found a bug?

Open an issue or send a pull request.
