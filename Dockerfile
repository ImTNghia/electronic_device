FROM richarvey/nginx-php-fpm:latest

WORKDIR /var/www/html
COPY . .

RUN composer install --no-dev --optimize-autoloader
RUN chown -R ngnx:nginx /var/www/html \
    && chmod -R 775 storage bootstrap/cache
CMD["./start.sh"]
