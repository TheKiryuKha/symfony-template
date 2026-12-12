FROM php:8.5.12-fpm-alpine3.24 AS {SERVICE_NAME}

### ---------------------------------------------------------- 
### Install git, supervisor, ngnix
### ---------------------------------------------------------- 
RUN apk add --no-cache \
    git \
    supervisor \
    nginx 

### ---------------------------------------------------------- 
### Setup PHP extensions and Composer
### ---------------------------------------------------------- 
ADD --chmod=0755 \
    https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions \
    /usr/local/bin/

RUN install-php-extensions intl \
    pdo_pgsql \
    bcmath \
    zip \
    opcache \
    @composer

### ---------------------------------------------------------- 
### Setup ENV vars
### ---------------------------------------------------------- 
ARG APP_ENV=dev
ENV APP_ENV=$APP_ENV    

ARG DATABASE_URL
ENV DATABASE_URL=$DATABASE_URL

### ---------------------------------------------------------- 
### Setup XDebug(???)
### ---------------------------------------------------------- 
# todo 

### ---------------------------------------------------------- 
### Setup PHP user
### ---------------------------------------------------------- 
ARG USER_ID=1000

RUN adduser -D -u $USER_ID app && addgroup app www-data

USER app

### ---------------------------------------------------------- 
### Copy supervisor and nginx configs 
### ---------------------------------------------------------- 
COPY docker/nginx/nginx.conf /etc/nginx/nginx.conf
COPY docker/nginx/nginx-default.conf /etc/nginx/conf.d/default.conf

COPY docker/supervisor /etc/supervisor

### ---------------------------------------------------------- 
### Copy project code
### ---------------------------------------------------------- 
COPY --chown=app:app . /var/www/{SERVICE_NAME}
WORKDIR /var/www/{SERVICE_NAME}
EXPOSE 8080

# todo: for now we are installing composer deps via command in Makefile
# when we will start deploying, don't forget to add deps installation section here

CMD ["supervisord", "-n", "-c", "/etc/supervisor/http.conf"]
