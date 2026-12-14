<?php
if(PHP_SAPI!=='cli'){http_response_code(404);exit;}
if(PHP_VERSION_ID<80300){fwrite(STDERR,"Выберите PHP 8.3 или новее в Open Server. Текущая версия: ".PHP_VERSION."\n");exit(1);}
foreach(['pdo_mysql','fileinfo'] as $ext)if(!extension_loaded($ext)){fwrite(STDERR,"Включите расширение $ext в выбранном PHP.\n");exit(1);}
$root=dirname(__DIR__);chdir($root);
echo "\nОткройте http://localhost:3000 в браузере.\nНе закрывайте консоль, пока пользуетесь сайтом. Для остановки: Ctrl+C.\n\n";
passthru(escapeshellarg(PHP_BINARY).' -S 127.0.0.1:3000 -t '.escapeshellarg($root.'/public').' '.escapeshellarg($root.'/router.php'),$code);exit($code);
