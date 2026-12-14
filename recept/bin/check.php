<?php
if(PHP_SAPI!=='cli')exit(1);
echo "PHP ".PHP_VERSION."\n";
if(PHP_VERSION_ID<80300){echo "Нужен PHP 8.3 или новее.\n";exit(1);}
foreach(['pdo_mysql','fileinfo'] as $ext){echo $ext.': '.(extension_loaded($ext)?'OK':'НЕ ВКЛЮЧЕНО')."\n";if(!extension_loaded($ext))exit(1);}
try{require __DIR__.'/../app/bootstrap.php';echo 'MySQL: '.db()->getAttribute(PDO::ATTR_SERVER_VERSION)."\n";echo 'Рецептов: '.sql('SELECT COUNT(*) FROM Recipes WHERE status="published"')->fetchColumn()."\n";echo 'Категорий: '.count(categories())."\n";echo "Готово. Запуск: php bin/serve.php\n";}catch(Throwable $e){echo "Не удалось подключиться к базе или найти таблицы.\nПроверьте config/local.php и импорт database/recipes_full.sql.\nПроверьте, что модуль MySQL в Open Server запущен.\n";exit(1);}
