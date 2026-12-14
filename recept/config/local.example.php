<?php
// Настройки только для локального Open Server. Меняйте значения в кавычках.
return [
    'APP_ENV' => 'local',
    'APP_URL' => 'http://localhost:3000',
    // Open Server 5 обычно использует 127.0.0.1. В Open Server 6 скопируйте
    // хост модуля MySQL из его настроек (например, MySQL-8.4).
    'DB_HOST' => '127.0.0.1',
    'DB_PORT' => '3306',
    'DB_NAME' => 'recipes',
    'DB_USER' => 'root',
    // Если пароль установлен, впишите его. Пустая строка не является универсальным паролем.
    'DB_PASSWORD' => '',
    'COOKIE_SECURE' => '0',
];
