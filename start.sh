php  artisan key:generate --force
php artisan migrate --force || true
php artisan storage:link || true

php-fpm -D
nginx -g "daemon off;"

