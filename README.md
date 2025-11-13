# Pet Project - Nginx + Docker

## Запуск проекта

### Требования
- Docker
- Docker Compose

### Быстрый старт

1. Клонируйте репозиторий
2. Перейдите в директорию проекта
3. Запустите контейнеры:

```bash
docker-compose up -d
```

4. Откройте браузер и перейдите по адресу: http://localhost:8080

### Остановка

```bash
docker-compose down
```

### Пересборка

```bash
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## Структура проекта

- `index.html` - главная страница
- `secureproxy.php` - PHP прокси для API запросов
- `style.css` - стили
- `scripts.js` - JavaScript
- `angular-core-16.2.0.js` - Angular библиотека

## Конфигурация

- Nginx настроен для обслуживания статических файлов и PHP
- PHP-FPM обрабатывает PHP скрипты
- Порт по умолчанию: 8080
- Все файлы монтируются в контейнер

