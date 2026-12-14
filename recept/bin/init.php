<?php
require __DIR__.'/../app/bootstrap.php';
if(PHP_SAPI!=='cli')exit(1);
$pdo=db();$pdo->exec(file_get_contents(ROOT.'/database/001_schema.sql'));
$cats=['breakfast'=>'Завтраки','soups'=>'Супы','main-dishes'=>'Основные блюда','salads'=>'Салаты','snacks'=>'Закуски','desserts'=>'Выпечка и десерты','drinks'=>'Напитки'];foreach($cats as $slug=>$name)sql('INSERT IGNORE INTO Categories(name,slug) VALUES (?,?)',[$name,$slug]);
sql('INSERT IGNORE INTO Users(name,email,password_hash,id_role) SELECT ?,?,?,id_role FROM Roles WHERE code="editor"',['Редакция','catalog@recipe.invalid',password_hash(bin2hex(random_bytes(32)),PASSWORD_DEFAULT)]);$author=(int)sql('SELECT id_user FROM Users WHERE email=?',['catalog@recipe.invalid'])->fetchColumn();$aliases=['томат'=>['помидор','помидоры','томаты'],'яйцо'=>['яйца'],'куриное филе'=>['курица','филе курицы'],'макароны'=>['паста'],'орех'=>['грецкий орех','орехи']];
// Distinct ingredient names are never automatically substituted.
foreach(json_decode(file_get_contents(ROOT.'/database/recipes.json'),true) as $r){if(sql('SELECT 1 FROM Recipes WHERE slug=?',[$r['slug']])->fetch())continue;foreach($r['ingredients'] as &$i){sql('INSERT IGNORE INTO Ingredients(name,aliases) VALUES (?,?)',[$i['name'],json_encode($aliases[$i['name']]??[],JSON_UNESCAPED_UNICODE)]);$i['id_ingredient']=(int)sql('SELECT id_ingredient FROM Ingredients WHERE name=?',[$i['name']])->fetchColumn();}unset($i);$r['id_category']=(int)sql('SELECT id_category FROM Categories WHERE slug=?',[$r['category']])->fetchColumn();$r['status']='published';save_recipe($r,['id_user'=>$author,'role'=>'admin']);}
echo "Каталог готов: ".sql('SELECT COUNT(*) FROM Recipes')->fetchColumn()." рецептов. Демонстрационные аккаунты создаются отдельно.\n";
