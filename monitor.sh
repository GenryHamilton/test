#!/bin/bash

# Скрипт мониторинга pet-проекта

echo "=== Pet Project Monitor ==="
echo "Время: $(date)"
echo

# Проверка статуса контейнера
echo "Статус контейнера:"
docker-compose ps

echo
echo "Использование ресурсов:"
docker stats --no-stream pet-project-web

echo
echo "Логи nginx (последние 10 строк):"
docker-compose logs --tail=10 web

echo
echo "Health check:"
curl -f http://localhost:8080/health 2>/dev/null && echo "OK" || echo "FAILED"

echo
echo "Проверка PHP:"
curl -s http://localhost:8080/secureproxy.php?e=ping_proxy 2>/dev/null && echo "PHP OK" || echo "PHP FAILED"
