-- Рецепт по составу: схема + 35 рецептов + локальные demo-аккаунты.
-- Импортируйте в НОВУЮ ПУСТУЮ базу recipes, выбранную в phpMyAdmin.

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categories` (
  `id_category` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  PRIMARY KEY (`id_category`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Favorites` (
  `id_user` bigint unsigned NOT NULL,
  `id_recipe` bigint unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`,`id_recipe`),
  KEY `id_recipe` (`id_recipe`),
  CONSTRAINT `Favorites_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `Users` (`id_user`) ON DELETE CASCADE,
  CONSTRAINT `Favorites_ibfk_2` FOREIGN KEY (`id_recipe`) REFERENCES `Recipes` (`id_recipe`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Ingredients` (
  `id_ingredient` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `aliases` json NOT NULL,
  PRIMARY KEY (`id_ingredient`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Login_Attempts` (
  `attempt_key` char(64) NOT NULL,
  `attempts` int unsigned NOT NULL,
  `window_started` datetime NOT NULL,
  PRIMARY KEY (`attempt_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Pantry_Items` (
  `id_user` bigint unsigned NOT NULL,
  `id_ingredient` bigint unsigned NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`,`id_ingredient`),
  KEY `id_ingredient` (`id_ingredient`),
  CONSTRAINT `Pantry_Items_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `Users` (`id_user`) ON DELETE CASCADE,
  CONSTRAINT `Pantry_Items_ibfk_2` FOREIGN KEY (`id_ingredient`) REFERENCES `Ingredients` (`id_ingredient`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Recipe_Ingredients` (
  `id_recipe` bigint unsigned NOT NULL,
  `id_ingredient` bigint unsigned NOT NULL,
  `amount` decimal(10,3) DEFAULT NULL,
  `unit` varchar(20) NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_recipe`,`id_ingredient`),
  KEY `id_ingredient` (`id_ingredient`),
  CONSTRAINT `Recipe_Ingredients_ibfk_1` FOREIGN KEY (`id_recipe`) REFERENCES `Recipes` (`id_recipe`) ON DELETE CASCADE,
  CONSTRAINT `Recipe_Ingredients_ibfk_2` FOREIGN KEY (`id_ingredient`) REFERENCES `Ingredients` (`id_ingredient`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Recipe_Steps` (
  `id_step` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_recipe` bigint unsigned NOT NULL,
  `step_no` smallint unsigned NOT NULL,
  `instruction` text NOT NULL,
  PRIMARY KEY (`id_step`),
  UNIQUE KEY `id_recipe` (`id_recipe`,`step_no`),
  CONSTRAINT `Recipe_Steps_ibfk_1` FOREIGN KEY (`id_recipe`) REFERENCES `Recipes` (`id_recipe`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Recipes` (
  `id_recipe` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_category` bigint unsigned NOT NULL,
  `id_author` bigint unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `minutes` smallint unsigned NOT NULL,
  `servings` smallint unsigned NOT NULL,
  `status` enum('draft','review','published','archive') NOT NULL DEFAULT 'draft',
  `image` varchar(255) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_recipe`),
  UNIQUE KEY `slug` (`slug`),
  KEY `id_category` (`id_category`),
  KEY `id_author` (`id_author`),
  KEY `ix_public` (`status`,`id_category`,`minutes`),
  CONSTRAINT `Recipes_ibfk_1` FOREIGN KEY (`id_category`) REFERENCES `Categories` (`id_category`),
  CONSTRAINT `Recipes_ibfk_2` FOREIGN KEY (`id_author`) REFERENCES `Users` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Roles` (
  `id_role` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) NOT NULL,
  `name` varchar(60) NOT NULL,
  PRIMARY KEY (`id_role`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Search_History` (
  `id_search` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_user` bigint unsigned NOT NULL,
  `parameters` json NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_search`),
  KEY `ix_history` (`id_user`,`created_at`),
  CONSTRAINT `Search_History_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `Users` (`id_user`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `System_Events` (
  `id_event` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kind` varchar(40) NOT NULL,
  `details` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_event`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Users` (
  `id_user` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_role` bigint unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(254) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `blocked` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `email` (`email`),
  KEY `id_role` (`id_role`),
  CONSTRAINT `Users_ibfk_1` FOREIGN KEY (`id_role`) REFERENCES `Roles` (`id_role`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

/*!40000 ALTER TABLE `Roles` DISABLE KEYS */;
INSERT INTO `Roles` VALUES (1,'user','Пользователь'),(2,'editor','Редактор'),(3,'admin','Администратор');
/*!40000 ALTER TABLE `Roles` ENABLE KEYS */;

/*!40000 ALTER TABLE `Users` DISABLE KEYS */;
INSERT INTO `Users` VALUES (1,2,'Редакция','catalog@recipe.invalid','$2y$10$EbJboXniFdJ7Q8AsMWm6pu9I3aRT39f.5/cAG3c./4/6n5xoDu/7.',0,'2026-12-01 11:28:39'),(2,1,'Анна','user@recipe.test','$2y$10$GPpugEl6/t//6wD/9rDSduGrubOQUku/SOROPTpbHH4TdmD8taxMy',0,'2026-12-01 11:28:39'),(3,2,'Редактор','editor@recipe.test','$2y$10$gQJgAqowIAzJPG1OLYtRDefLQvpW41VQroArUQHpQERd5X.OGXMoO',0,'2026-12-01 11:28:40'),(4,3,'Администратор','admin@recipe.test','$2y$10$XLwcYOn1L/YGn8vIqUnq1.xZacX4gtL8Ip8AkHMJNAcTcouSQ6hNy',0,'2026-12-01 11:28:40');
/*!40000 ALTER TABLE `Users` ENABLE KEYS */;

/*!40000 ALTER TABLE `Categories` DISABLE KEYS */;
INSERT INTO `Categories` VALUES (1,'Завтраки','breakfast'),(2,'Супы','soups'),(3,'Основные блюда','main-dishes'),(4,'Салаты','salads'),(5,'Закуски','snacks'),(6,'Выпечка и десерты','desserts'),(7,'Напитки','drinks');
/*!40000 ALTER TABLE `Categories` ENABLE KEYS */;

/*!40000 ALTER TABLE `Ingredients` DISABLE KEYS */;
INSERT INTO `Ingredients` VALUES (1,'яйцо','[\"яйца\"]'),(2,'томат','[\"помидор\", \"помидоры\", \"томаты\"]'),(3,'молоко','[]'),(4,'масло','[]'),(5,'соль','[]'),(6,'овсяные хлопья','[]'),(8,'банан','[]'),(9,'вода','[]'),(10,'корица','[]'),(11,'творог','[]'),(13,'мука','[]'),(14,'сахар','[]'),(16,'сметана','[]'),(17,'хлеб','[]'),(18,'авокадо','[]'),(19,'лимон','[]'),(22,'шпинат','[]'),(25,'тыква','[]'),(26,'лук','[]'),(27,'сливки','[]'),(31,'чечевица','[]'),(32,'морковь','[]'),(38,'куриное филе','[\"курица\", \"филе курицы\"]'),(39,'рис','[]'),(41,'картофель','[]'),(44,'шампиньоны','[]'),(50,'брокколи','[]'),(55,'макароны','[\"паста\"]'),(57,'чеснок','[]'),(61,'базилик','[]'),(69,'гречка','[]'),(76,'кабачок','[]'),(77,'болгарский перец','[]'),(81,'фасоль консервированная','[]'),(88,'огурец','[]'),(89,'фета','[]'),(93,'нут консервированный','[]'),(99,'капуста','[]'),(109,'укроп','[]'),(110,'свёкла варёная','[]'),(111,'орех','[\"грецкий орех\", \"орехи\"]'),(112,'йогурт','[]'),(115,'лаваш','[]'),(116,'сыр','[]'),(126,'кунжут','[]'),(134,'паприка','[]'),(141,'яблоко','[]'),(148,'ягоды','[]'),(149,'мёд','[]'),(154,'какао','[]'),(159,'разрыхлитель','[]'),(167,'мята','[]');
/*!40000 ALTER TABLE `Ingredients` ENABLE KEYS */;

/*!40000 ALTER TABLE `Recipes` DISABLE KEYS */;
INSERT INTO `Recipes` VALUES (1,1,1,'Омлет с томатами','omelet-tomatoes','Нежный омлет с сочными томатами для неспешного утра.',15,2,'published','/assets/photos/eggs.webp','2026-12-01 11:28:39'),(2,1,1,'Овсянка с бананом','banana-oatmeal','Тёплая каша с бананом и щепоткой корицы.',12,2,'published','/assets/photos/breakfast.webp','2026-12-01 11:28:39'),(3,1,1,'Сырники со сметаной','syrniki','Золотистые сырники с мягкой творожной серединкой.',25,2,'published','/assets/photos/breakfast.webp','2026-12-01 11:28:39'),(4,1,1,'Тост с авокадо','avocado-toast','Хрустящий хлеб, спелое авокадо и немного лимона.',10,2,'published','/assets/photos/green-salad.webp','2026-12-01 11:28:39'),(5,1,1,'Яичница со шпинатом','spinach-eggs','Быстрый завтрак из яиц и свежей зелени.',10,2,'published','/assets/photos/eggs.webp','2026-12-01 11:28:39'),(6,2,1,'Тыквенный крем-суп','pumpkin-soup','Бархатный суп с тыквой и сливками.',35,2,'published','/assets/photos/soup.webp','2026-12-01 11:28:39'),(7,2,1,'Чечевичный суп','lentil-soup','Сытный суп из красной чечевицы и овощей.',35,2,'published','/assets/photos/soup.webp','2026-12-01 11:28:39'),(8,2,1,'Куриный суп с рисом','chicken-rice-soup','Домашний суп с курицей, рисом и овощами.',40,2,'published','/assets/photos/soup.webp','2026-12-01 11:28:39'),(9,2,1,'Грибной суп','mushroom-soup','Ароматный суп с шампиньонами и картофелем.',35,2,'published','/assets/photos/soup.webp','2026-12-01 11:28:39'),(10,2,1,'Суп из брокколи','broccoli-soup','Простой зелёный крем-суп со сливками.',25,2,'published','/assets/photos/soup.webp','2026-12-01 11:28:39'),(11,3,1,'Паста с томатами','tomato-pasta','Паста в томатном соусе с чесноком и базиликом.',20,2,'published','/assets/photos/pasta.webp','2026-12-01 11:28:39'),(12,3,1,'Курица с рисом','chicken-rice','Ужин на одной сковороде с курицей и рисом.',35,2,'published','/assets/photos/chicken.webp','2026-12-01 11:28:39'),(13,3,1,'Гречка с грибами','buckwheat-mushrooms','Рассыпчатая гречка с обжаренными шампиньонами.',30,2,'published','/assets/photos/grain-bowl.webp','2026-12-01 11:28:39'),(14,3,1,'Запечённые овощи','roasted-vegetables','Картофель, кабачок и перец с румяными краями.',40,2,'published','/assets/photos/vegetables.webp','2026-12-01 11:28:39'),(15,3,1,'Рис с фасолью','rice-beans','Яркий рис с фасолью, томатами и перцем.',30,2,'published','/assets/photos/grain-bowl.webp','2026-12-01 11:28:39'),(16,4,1,'Салат с томатами и фетой','tomato-feta-salad','Сочные овощи, мягкая фета и простая лимонная заправка.',10,2,'published','/assets/photos/salad.webp','2026-12-01 11:28:39'),(17,4,1,'Салат с нутом','chickpea-salad','Хрустящий салат с нутом и свежими овощами.',15,2,'published','/assets/photos/green-salad.webp','2026-12-01 11:28:39'),(18,4,1,'Капустный салат','cabbage-salad','Свежая капуста с морковью и лимонной заправкой.',15,2,'published','/assets/photos/green-salad.webp','2026-12-01 11:28:39'),(19,4,1,'Салат из огурцов и яиц','cucumber-egg-salad','Простой салат со сметанной заправкой.',20,2,'published','/assets/photos/salad.webp','2026-12-01 11:28:39'),(20,4,1,'Салат со свёклой','beet-salad','Варёная свёкла с грецким орехом и йогуртом.',15,2,'published','/assets/photos/beet-salad.webp','2026-12-01 11:38:42'),(21,5,1,'Рулеты из лаваша','lavash-rolls','Тёплый лаваш с расплавленным сыром и томатами.',15,2,'published','/assets/photos/bowl.webp','2026-12-01 11:28:39'),(22,5,1,'Брускетта с томатами','bruschetta','Хрустящий хлеб с томатами и чесноком.',15,2,'published','/assets/photos/vegetables.webp','2026-12-01 11:28:39'),(23,5,1,'Хумус','hummus','Нежная закуска из готового нута с кунжутом.',15,2,'published','/assets/photos/hummus.webp','2026-12-01 11:38:42'),(24,5,1,'Картофельные дольки','potato-wedges','Хрустящие картофельные дольки из духовки.',40,2,'published','/assets/photos/vegetables.webp','2026-12-01 11:28:39'),(25,5,1,'Сырные гренки','cheese-toast','Горячие гренки с сыром и яйцом.',12,2,'published','/assets/photos/breakfast.webp','2026-12-01 11:28:39'),(26,6,1,'Яблочная шарлотка','apple-charlotte','Домашний пирог с яблоками и воздушным тестом.',55,2,'published','/assets/photos/apple-cake.webp','2026-12-01 11:38:42'),(27,6,1,'Творожный десерт с ягодами','berry-quark','Творожный крем с ягодами без выпечки.',10,2,'published','/assets/photos/dessert.webp','2026-12-01 11:28:39'),(28,6,1,'Банановое печенье','banana-cookies','Мягкое печенье из банана и овсяных хлопьев.',30,2,'published','/assets/photos/cookies.webp','2026-12-01 11:38:42'),(29,6,1,'Шоколадный кекс','chocolate-cake','Небольшой шоколадный кекс к чаю.',40,2,'published','/assets/photos/chocolate-cake.webp','2026-12-01 11:38:42'),(30,6,1,'Запечённые яблоки','baked-apples','Тёплые яблоки с мёдом и орехами.',30,2,'published','/assets/photos/dessert.webp','2026-12-01 11:28:39'),(31,7,1,'Домашний лимонад','lemonade','Освежающий лимонад с мятой.',10,2,'published','/assets/photos/lemonade.webp','2026-12-01 11:28:39'),(32,7,1,'Банановый смузи','banana-smoothie','Густой смузи с бананом и йогуртом.',5,2,'published','/assets/photos/smoothies.webp','2026-12-01 11:28:39'),(33,7,1,'Ягодный морс','berry-mors','Домашний ягодный напиток.',20,2,'published','/assets/photos/lemonade.webp','2026-12-01 11:28:39'),(34,7,1,'Какао на молоке','hot-cocoa','Горячий шоколадный напиток из какао.',10,2,'published','/assets/photos/smoothies.webp','2026-12-01 11:28:39'),(35,7,1,'Яблочный компот','apple-compote','Простой компот из свежих яблок.',25,2,'published','/assets/photos/lemonade.webp','2026-12-01 11:28:39');
/*!40000 ALTER TABLE `Recipes` ENABLE KEYS */;

/*!40000 ALTER TABLE `Recipe_Ingredients` DISABLE KEYS */;
INSERT INTO `Recipe_Ingredients` VALUES (1,1,4.000,'шт',1),(1,2,200.000,'г',1),(1,3,80.000,'мл',1),(1,4,10.000,'г',1),(1,5,NULL,'по вкусу',1),(2,3,350.000,'мл',1),(2,6,100.000,'г',1),(2,8,1.000,'шт',1),(2,9,100.000,'мл',1),(2,10,NULL,'по вкусу',0),(3,1,1.000,'шт',1),(3,4,15.000,'г',1),(3,11,300.000,'г',1),(3,13,50.000,'г',1),(3,14,20.000,'г',1),(3,16,60.000,'г',0),(4,5,NULL,'по вкусу',1),(4,17,4.000,'ломтика',1),(4,18,1.000,'шт',1),(4,19,0.250,'шт',1),(5,1,4.000,'шт',1),(5,4,10.000,'г',1),(5,5,NULL,'по вкусу',1),(5,22,100.000,'г',1),(6,4,15.000,'г',1),(6,5,NULL,'по вкусу',1),(6,9,500.000,'мл',1),(6,25,500.000,'г',1),(6,26,100.000,'г',1),(6,27,100.000,'мл',1),(7,2,200.000,'г',1),(7,4,15.000,'г',1),(7,5,NULL,'по вкусу',1),(7,9,900.000,'мл',1),(7,26,100.000,'г',1),(7,31,150.000,'г',1),(7,32,100.000,'г',1),(8,5,NULL,'по вкусу',1),(8,9,1100.000,'мл',1),(8,32,80.000,'г',1),(8,38,250.000,'г',1),(8,39,60.000,'г',1),(8,41,200.000,'г',1),(9,4,15.000,'г',1),(9,5,NULL,'по вкусу',1),(9,9,900.000,'мл',1),(9,26,100.000,'г',1),(9,41,250.000,'г',1),(9,44,250.000,'г',1),(10,5,NULL,'по вкусу',1),(10,9,600.000,'мл',1),(10,27,100.000,'мл',1),(10,41,150.000,'г',1),(10,50,400.000,'г',1),(11,2,300.000,'г',1),(11,4,20.000,'г',1),(11,5,NULL,'по вкусу',1),(11,9,2000.000,'мл',1),(11,55,180.000,'г',1),(11,57,2.000,'зубчика',1),(11,61,NULL,'по вкусу',0),(12,4,15.000,'г',1),(12,5,NULL,'по вкусу',1),(12,9,350.000,'мл',1),(12,26,80.000,'г',1),(12,32,100.000,'г',1),(12,38,300.000,'г',1),(12,39,150.000,'г',1),(13,4,20.000,'г',1),(13,5,NULL,'по вкусу',1),(13,9,350.000,'мл',1),(13,26,100.000,'г',1),(13,44,250.000,'г',1),(13,69,150.000,'г',1),(14,4,25.000,'г',1),(14,5,NULL,'по вкусу',1),(14,41,300.000,'г',1),(14,76,250.000,'г',1),(14,77,200.000,'г',1),(15,2,200.000,'г',1),(15,4,15.000,'г',1),(15,5,NULL,'по вкусу',1),(15,9,350.000,'мл',1),(15,39,150.000,'г',1),(15,77,150.000,'г',1),(15,81,200.000,'г',1),(16,2,250.000,'г',1),(16,4,20.000,'г',1),(16,5,NULL,'по вкусу',0),(16,19,0.250,'шт',1),(16,88,200.000,'г',1),(16,89,100.000,'г',1),(17,2,150.000,'г',1),(17,4,20.000,'г',1),(17,5,NULL,'по вкусу',1),(17,19,0.250,'шт',1),(17,88,150.000,'г',1),(17,93,250.000,'г',1),(18,4,20.000,'г',1),(18,5,NULL,'по вкусу',1),(18,19,0.250,'шт',1),(18,32,100.000,'г',1),(18,99,300.000,'г',1),(19,1,3.000,'шт',1),(19,5,NULL,'по вкусу',1),(19,9,700.000,'мл',1),(19,16,60.000,'г',1),(19,88,250.000,'г',1),(19,109,NULL,'по вкусу',0),(20,5,NULL,'по вкусу',1),(20,57,1.000,'зубчик',1),(20,110,300.000,'г',1),(20,111,40.000,'г',1),(20,112,60.000,'г',1),(21,2,150.000,'г',1),(21,4,10.000,'г',1),(21,115,120.000,'г',1),(21,116,120.000,'г',1),(22,2,250.000,'г',1),(22,4,15.000,'г',1),(22,5,NULL,'по вкусу',1),(22,17,4.000,'ломтика',1),(22,57,1.000,'зубчик',1),(22,61,NULL,'по вкусу',0),(23,4,20.000,'г',1),(23,5,NULL,'по вкусу',1),(23,9,50.000,'мл',1),(23,19,0.500,'шт',1),(23,57,1.000,'зубчик',1),(23,93,300.000,'г',1),(23,126,30.000,'г',1),(24,4,25.000,'г',1),(24,5,NULL,'по вкусу',1),(24,41,500.000,'г',1),(24,134,1.000,'ч. л.',1),(25,1,1.000,'шт',1),(25,3,40.000,'мл',1),(25,4,10.000,'г',1),(25,17,4.000,'ломтика',1),(25,116,80.000,'г',1),(26,1,3.000,'шт',1),(26,4,10.000,'г',1),(26,13,120.000,'г',1),(26,14,100.000,'г',1),(26,141,350.000,'г',1),(27,11,250.000,'г',1),(27,112,120.000,'г',1),(27,148,150.000,'г',1),(27,149,20.000,'г',1),(28,6,130.000,'г',1),(28,8,2.000,'шт',1),(28,10,NULL,'по вкусу',0),(29,1,2.000,'шт',1),(29,3,100.000,'мл',1),(29,4,50.000,'г',1),(29,13,120.000,'г',1),(29,14,80.000,'г',1),(29,154,25.000,'г',1),(29,159,5.000,'г',1),(30,10,NULL,'по вкусу',0),(30,111,30.000,'г',1),(30,141,2.000,'шт',1),(30,149,30.000,'г',1),(31,9,700.000,'мл',1),(31,14,40.000,'г',1),(31,19,1.000,'шт',1),(31,167,10.000,'г',1),(32,3,150.000,'мл',1),(32,8,2.000,'шт',1),(32,112,200.000,'г',1),(33,9,800.000,'мл',1),(33,14,40.000,'г',1),(33,148,200.000,'г',1),(34,3,450.000,'мл',1),(34,9,50.000,'мл',1),(34,14,25.000,'г',1),(34,154,20.000,'г',1),(35,9,900.000,'мл',1),(35,10,NULL,'по вкусу',0),(35,14,40.000,'г',1),(35,141,350.000,'г',1);
/*!40000 ALTER TABLE `Recipe_Ingredients` ENABLE KEYS */;

/*!40000 ALTER TABLE `Recipe_Steps` DISABLE KEYS */;
INSERT INTO `Recipe_Steps` VALUES (1,1,1,'Вымойте томаты и нарежьте кубиками. Взбейте яйца с молоком и солью.'),(2,1,2,'Растопите масло на сковороде. Прогрейте томаты 2–3 минуты.'),(3,1,3,'Залейте яичной смесью и готовьте под крышкой на слабом огне 7–9 минут до полного схватывания яиц.'),(4,2,1,'Соедините молоко и воду в кастрюле, доведите до слабого кипения.'),(5,2,2,'Всыпьте хлопья и варите 5–8 минут, помешивая; уточните время на упаковке.'),(6,2,3,'Добавьте нарезанный банан. По желанию посыпьте корицей и подавайте.'),(7,3,1,'Разомните творог, смешайте с яйцом, сахаром и 35 г муки.'),(8,3,2,'Сформируйте небольшие сырники, обваляйте в оставшейся муке.'),(9,3,3,'Обжарьте на масле по 4–5 минут с каждой стороны на умеренном огне, затем прогрейте под крышкой. Подавайте со сметаной по желанию.'),(10,4,1,'Подсушите хлеб в тостере или на сухой сковороде.'),(11,4,2,'Разомните мякоть авокадо с лимонным соком и солью.'),(12,4,3,'Намажьте на горячие тосты и подавайте сразу.'),(13,5,1,'Промойте шпинат, удалите грубые стебли.'),(14,5,2,'Разогрейте масло и припустите шпинат 1–2 минуты.'),(15,5,3,'Добавьте яйца и соль. Готовьте под крышкой до полного схватывания белка и желтка.'),(16,6,1,'Очистите тыкву и лук, нарежьте небольшими кусочками.'),(17,6,2,'Прогрейте лук на масле, добавьте тыкву и воду. Варите 20 минут до мягкости.'),(18,6,3,'Измельчите погружным блендером. Добавьте сливки и соль, прогрейте без бурного кипения.'),(19,7,1,'Промойте чечевицу. Лук и морковь измельчите.'),(20,7,2,'Прогрейте овощи на масле 5 минут. Добавьте томаты, чечевицу и воду.'),(21,7,3,'Варите 20–25 минут до мягкости чечевицы. Посолите и подавайте.'),(22,8,1,'Нарежьте курицу и залейте водой. После закипания снимите пену и варите 15 минут.'),(23,8,2,'Добавьте промытый рис, нарезанный картофель и морковь.'),(24,8,3,'Варите ещё 20 минут до готовности риса, овощей и курицы. Посолите; температура в центре курицы должна достигать 74 °C.'),(25,9,1,'Нарежьте грибы, лук и картофель.'),(26,9,2,'Обжарьте лук и грибы на масле 7 минут.'),(27,9,3,'Добавьте воду и картофель. Варите 20 минут до мягкости картофеля, посолите.'),(28,10,1,'Нарежьте картофель и варите в воде 12 минут.'),(29,10,2,'Добавьте брокколи и варите ещё 7–8 минут.'),(30,10,3,'Измельчите блендером, добавьте сливки и соль. Прогрейте и подавайте.'),(31,11,1,'Вскипятите подсоленную воду и сварите пасту по инструкции на упаковке.'),(32,11,2,'Прогрейте чеснок на масле 30 секунд, добавьте нарезанные томаты и тушите 8–10 минут.'),(33,11,3,'Смешайте пасту с соусом, при необходимости добавьте немного воды от варки. Базилик добавьте по желанию.'),(34,12,1,'Нарежьте курицу, морковь и лук. Рис промойте.'),(35,12,2,'Обжарьте курицу и овощи на масле 7 минут.'),(36,12,3,'Добавьте рис, воду и соль. Готовьте под крышкой 20–25 минут до готовности риса и курицы; центр курицы — не ниже 74 °C.'),(37,13,1,'Промойте гречку, залейте водой и варите под крышкой 20 минут.'),(38,13,2,'Обжарьте нарезанный лук и грибы на масле до испарения жидкости.'),(39,13,3,'Смешайте с готовой гречкой, посолите и прогрейте 2 минуты.'),(40,14,1,'Разогрейте духовку до 200 °C. Нарежьте овощи примерно одинаковыми кусочками.'),(41,14,2,'Перемешайте с маслом и солью, выложите одним слоем.'),(42,14,3,'Запекайте 30–35 минут, один раз перемешав. Проверьте мягкость картофеля.'),(43,15,1,'Промойте рис. Перец нарежьте и прогрейте на масле.'),(44,15,2,'Добавьте рис, воду, томаты и соль. Готовьте под крышкой 18–20 минут.'),(45,15,3,'Промойте фасоль, добавьте к рису и прогрейте ещё 5 минут.'),(46,16,1,'Вымойте и нарежьте томаты и огурец.'),(47,16,2,'Добавьте раскрошенную фету.'),(48,16,3,'Заправьте маслом и лимонным соком, аккуратно перемешайте. Соль добавляйте только при необходимости.'),(49,17,1,'Промойте нут и дайте воде стечь.'),(50,17,2,'Нарежьте огурец и томаты.'),(51,17,3,'Смешайте, добавьте масло, лимонный сок и соль. Подавайте сразу.'),(52,18,1,'Тонко нашинкуйте капусту и слегка разомните с солью.'),(53,18,2,'Морковь натрите на крупной тёрке.'),(54,18,3,'Смешайте овощи с маслом и лимонным соком. Оставьте на 5 минут.'),(55,19,1,'Сварите яйца вкрутую: 10 минут после закипания. Остудите под холодной водой.'),(56,19,2,'Нарежьте очищенные яйца и огурцы.'),(57,19,3,'Добавьте сметану и соль, перемешайте. Укроп добавьте по желанию.'),(58,20,1,'Натрите готовую варёную свёклу.'),(59,20,2,'Измельчите орехи и чеснок.'),(60,20,3,'Смешайте с йогуртом и солью. Указанное время не включает предварительную варку свёклы: используется готовая.'),(61,21,1,'Натрите сыр, томат нарежьте мелкими кубиками.'),(62,21,2,'Распределите начинку по лавашу и сверните плотно.'),(63,21,3,'Обжарьте на слегка смазанной сковороде по 3 минуты с каждой стороны.'),(64,22,1,'Подсушите хлеб на сухой сковороде.'),(65,22,2,'Нарежьте томаты, смешайте с маслом, чесноком и солью.'),(66,22,3,'Выложите начинку на хлеб непосредственно перед подачей. По желанию добавьте базилик.'),(67,23,1,'Подсушите кунжут на сухой сковороде 2 минуты.'),(68,23,2,'Промойте нут. Измельчите в блендере вместе с кунжутом, чесноком и лимонным соком.'),(69,23,3,'Добавьте масло, воду и соль. Взбейте до гладкости, регулируя густоту водой.'),(70,24,1,'Разогрейте духовку до 210 °C. Картофель хорошо вымойте и нарежьте дольками.'),(71,24,2,'Обсушите, смешайте с маслом, паприкой и солью.'),(72,24,3,'Запекайте 30–35 минут до мягкости внутри, перевернув в середине приготовления.'),(73,25,1,'Смешайте яйцо, молоко и натёртый сыр.'),(74,25,2,'Распределите массу по хлебу.'),(75,25,3,'Готовьте на сковороде с маслом под крышкой до расплавления сыра и полного схватывания яйца, около 7–8 минут.'),(76,26,1,'Разогрейте духовку до 180 °C. Смажьте небольшую форму маслом, разложите нарезанные яблоки.'),(77,26,2,'Взбейте яйца с сахаром 5 минут. Аккуратно вмешайте муку.'),(78,26,3,'Залейте яблоки тестом и выпекайте 35–40 минут. Проверьте готовность сухой шпажкой.'),(79,27,1,'Вымойте и обсушите свежие ягоды.'),(80,27,2,'Взбейте творог с йогуртом и мёдом до кремовой консистенции.'),(81,27,3,'Разложите крем и ягоды слоями в стаканы. Храните в холодильнике до подачи.'),(82,28,1,'Разогрейте духовку до 180 °C. Разомните спелые бананы.'),(83,28,2,'Смешайте с хлопьями и по желанию корицей. Дайте постоять 5 минут.'),(84,28,3,'Сформируйте небольшие лепёшки на пергаменте. Выпекайте 18–20 минут.'),(85,29,1,'Разогрейте духовку до 180 °C. Взбейте яйца с сахаром.'),(86,29,2,'Добавьте молоко и растопленное масло, затем муку, какао и разрыхлитель.'),(87,29,3,'Переложите в небольшую форму и выпекайте 25–30 минут. Проверьте сухой шпажкой.'),(88,30,1,'Разогрейте духовку до 180 °C. Удалите сердцевину яблок, не прорезая дно.'),(89,30,2,'Наполните мёдом и измельчёнными орехами. По желанию добавьте корицу.'),(90,30,3,'Запекайте 20–25 минут до мягкости. Немного остудите перед подачей.'),(91,31,1,'Растворите сахар в 100 мл тёплой воды.'),(92,31,2,'Выжмите сок лимона, соедините с сиропом и оставшейся прохладной водой.'),(93,31,3,'Добавьте вымытую мяту, перемешайте. Подавайте охлаждённым.'),(94,32,1,'Очистите бананы и нарежьте.'),(95,32,2,'Сложите бананы, йогурт и молоко в блендер.'),(96,32,3,'Взбейте до однородности и сразу разлейте по стаканам.'),(97,33,1,'Промойте ягоды и разомните.'),(98,33,2,'Залейте водой, доведите до кипения и варите 5 минут.'),(99,33,3,'Добавьте сахар, перемешайте и процедите. Остудите перед подачей.'),(100,34,1,'Смешайте какао с сахаром и водой до однородной пасты.'),(101,34,2,'Постепенно добавьте молоко, размешивая венчиком.'),(102,34,3,'Нагрейте до первых пузырьков и проварите 1 минуту на слабом огне. Подавайте тёплым.'),(103,35,1,'Вымойте яблоки, удалите сердцевины и нарежьте.'),(104,35,2,'Вскипятите воду, добавьте яблоки и сахар.'),(105,35,3,'Варите 12–15 минут. По желанию добавьте корицу, дайте настояться под крышкой.');
/*!40000 ALTER TABLE `Recipe_Steps` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

