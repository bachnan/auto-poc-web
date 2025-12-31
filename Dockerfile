FROM php:8.1-apache

# Copy toàn bộ source vào Apache root
COPY . /var/www/html/

# Bật mod rewrite (không bắt buộc nhưng nên có)
RUN a2enmod rewrite

# Set quyền (tránh lỗi permission)
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
