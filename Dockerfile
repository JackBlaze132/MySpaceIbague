FROM wordpress:php8.1-apache

# Install additional PHP extensions if needed (e.g., for WooCommerce / MercadoPago)
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Enable Apache mod_rewrite (required for WordPress permalinks)
RUN a2enmod rewrite

# Optional: increase upload size for media files
RUN echo "upload_max_filesize = 64M\npost_max_size = 64M\nmax_execution_time = 300" \
    > /usr/local/etc/php/conf.d/custom.ini
