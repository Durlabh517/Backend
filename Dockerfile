FROM php:8.2-apache

# Install Postgres PDO driver
RUN docker-php-ext-install pdo pdo_pgsql

# Enable Apache mod_rewrite (needed later for routing APIs)
RUN a2enmod rewrite

# Copy source code into container
COPY src/ /var/www/html/

# Set working directory
WORKDIR /var/www/html
