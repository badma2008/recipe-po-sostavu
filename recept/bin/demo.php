<?php
require __DIR__.'/../app/bootstrap.php';
if(PHP_SAPI!=='cli'||getenv('APP_ENV')!=='local'){fwrite(STDERR,"Только для локальной разработки (APP_ENV=local).\n");exit(1);}
foreach(['user'=>'Анна','editor'=>'Редактор','admin'=>'Администратор'] as $role=>$name){$email=$role.'@recipe.test';if(!sql('SELECT 1 FROM Users WHERE email=?',[$email])->fetch())sql('INSERT INTO Users(name,email,password_hash,id_role) SELECT ?,?,?,id_role FROM Roles WHERE code=?',[$name,$email,password_hash('RecipeDemo2026!',PASSWORD_DEFAULT),$role]);echo "$email / RecipeDemo2026!\n";}
echo "Удалите демонстрационные аккаунты перед публикацией.\n";
