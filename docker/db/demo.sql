CREATE DATABASE IF NOT EXISTS queen_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci; USE queen_db;
/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `adresses_livraison`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `adresses_livraison` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int(11) NOT NULL,
  `titre` varchar(50) DEFAULT 'Domicile',
  `adresse_complete` text NOT NULL,
  `ville` varchar(100) NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `est_principale` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `adresses_livraison_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `annonces_promo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `annonces_promo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `texte` varchar(255) NOT NULL,
  `lien` varchar(255) DEFAULT NULL,
  `couleur_fond` varchar(20) DEFAULT '#000000',
  `couleur_texte` varchar(20) DEFAULT '#FFFFFF',
  `date_debut` datetime DEFAULT NULL,
  `date_fin` datetime DEFAULT NULL,
  `est_actif` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `avis_produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `avis_produits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produit_id` int(11) NOT NULL,
  `utilisateur_id` int(11) NOT NULL,
  `note` int(11) NOT NULL CHECK (`note` >= 1 and `note` <= 5),
  `commentaire` text DEFAULT NULL,
  `est_approuve` tinyint(1) DEFAULT 0,
  `date_avis` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `produit_id` (`produit_id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `avis_produits_ibfk_1` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE,
  CONSTRAINT `avis_produits_ibfk_2` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=855 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `commandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commandes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `date_commande` datetime DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `statut` enum('En attente','Acceptee','Refusee','Livree') DEFAULT 'En attente',
  `nom_livraison` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `ville` varchar(80) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `statut_vu` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `commandes_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `utilisateurs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `details_commandes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `details_commandes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `commande_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `variante_id` int(11) DEFAULT NULL,
  `quantite` int(11) NOT NULL,
  `prix_unitaire` decimal(10,2) NOT NULL,
  `pack_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `commande_id` (`commande_id`),
  KEY `produit_id` (`produit_id`),
  KEY `details_commandes_variante_id_foreign` (`variante_id`),
  KEY `details_commandes_pack_id_foreign` (`pack_id`),
  CONSTRAINT `details_commandes_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`),
  CONSTRAINT `details_commandes_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`),
  CONSTRAINT `details_commandes_pack_id_foreign` FOREIGN KEY (`pack_id`) REFERENCES `packs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `details_commandes_variante_id_foreign` FOREIGN KEY (`variante_id`) REFERENCES `variantes_produits` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `favoris`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `favoris` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `date_ajout` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `utilisateur_id` (`utilisateur_id`,`produit_id`),
  KEY `produit_id` (`produit_id`),
  CONSTRAINT `favoris_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `favoris_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `images_produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `images_produits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produit_id` int(11) NOT NULL,
  `chemin_image` varchar(255) NOT NULL,
  `est_principale` tinyint(1) DEFAULT 0,
  `ordre_affichage` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `produit_id` (`produit_id`),
  CONSTRAINT `images_produits_ibfk_1` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `liens_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `liens_service` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `whatsapp` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `gmail` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `pack_produit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pack_produit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pack_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `quantite` int(11) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `pack_id` (`pack_id`),
  KEY `produit_id` (`produit_id`),
  CONSTRAINT `pack_produit_ibfk_1` FOREIGN KEY (`pack_id`) REFERENCES `packs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pack_produit_ibfk_2` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `packs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `packs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `prix_promo` decimal(10,2) NOT NULL,
  `est_actif` tinyint(1) DEFAULT 1,
  `date_creation` datetime DEFAULT current_timestamp(),
  `couleur_fond` varchar(20) NOT NULL DEFAULT '#735A65',
  `couleur_texte` varchar(20) NOT NULL DEFAULT '#FFFFFF',
  `texte_bouton` varchar(40) NOT NULL DEFAULT 'Voir le pack',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `paiements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `paiements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `commande_id` int(11) NOT NULL,
  `montant` decimal(10,2) NOT NULL,
  `methode` varchar(50) DEFAULT 'Livraison',
  `statut` enum('Non paye','Paye') DEFAULT 'Non paye',
  PRIMARY KEY (`id`),
  UNIQUE KEY `commande_id` (`commande_id`),
  CONSTRAINT `paiements_ibfk_1` FOREIGN KEY (`commande_id`) REFERENCES `commandes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parametres_header`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `parametres_header` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom_marque` varchar(150) NOT NULL DEFAULT 'QUEEN-Cosmetics',
  `couleur_fond` varchar(20) DEFAULT '#000000',
  `couleur_texte` varchar(20) DEFAULT '#D4AF37',
  `est_actif` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `parametres_theme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `parametres_theme` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `valeurs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`valeurs`)),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=337 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `produits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `categorie` varchar(50) DEFAULT NULL,
  `sous_categorie` varchar(100) DEFAULT NULL,
  `marque` varchar(100) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `tranche_age` varchar(50) DEFAULT NULL,
  `prix` decimal(10,2) NOT NULL,
  `quantite_stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `promotion` int(11) NOT NULL DEFAULT 0,
  `supprime_le` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=220 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `publicites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publicites` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `reduction` int(11) DEFAULT 0,
  `produit_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `reclamations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reclamations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `utilisateur_id` int(11) DEFAULT NULL,
  `sujet` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `statut` enum('Ouvert','En cours','Resolu') DEFAULT 'Ouvert',
  `date_reclamation` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `utilisateur_id` (`utilisateur_id`),
  CONSTRAINT `reclamations_ibfk_1` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateurs` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tentatives_connexion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tentatives_connexion` (
  `cle` varchar(64) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `date_tentative` datetime NOT NULL,
  KEY `idx_tentatives` (`cle`,`date_tentative`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `usps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usps` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `icone` varchar(100) DEFAULT NULL,
  `texte` varchar(255) NOT NULL,
  `lien` varchar(255) DEFAULT NULL,
  `ordre_affichage` int(11) DEFAULT 0,
  `est_actif` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `utilisateurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `date_naissance` date DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `role` enum('client','admin','responsable_produits','responsable_commandes') DEFAULT 'client',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `variantes_produits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `variantes_produits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produit_id` int(11) NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `couleur` varchar(50) DEFAULT NULL,
  `taille` varchar(20) DEFAULT NULL,
  `volume_ml` int(11) DEFAULT NULL,
  `poids_g` int(11) DEFAULT NULL,
  `quantite_pieces` int(11) DEFAULT NULL,
  `prix` decimal(10,2) DEFAULT NULL,
  `quantite_stock` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `produit_id` (`produit_id`),
  CONSTRAINT `variantes_produits_ibfk_1` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=878 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

/*M!999999\- enable the sandbox mode */ 

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

LOCK TABLES `produits` WRITE;
/*!40000 ALTER TABLE `produits` DISABLE KEYS */;
INSERT INTO `produits` VALUES
(1,'Rouge a levres','Maquillage',NULL,NULL,NULL,NULL,80.00,18,'rouge-a-levres-49730228.webp',0,'2026-11-08 13:25:27'),
(2,'Mascara','Maquillage',NULL,NULL,NULL,NULL,95.00,13,'mascara-67b77147.webp',0,'2026-11-08 13:25:22'),
(3,'Parfum Rose','Parfum',NULL,NULL,NULL,NULL,250.00,38,'parfum-rose-69e49c2f.webp',0,NULL),
(4,'Creme visage','Soin',NULL,NULL,NULL,NULL,120.00,22,'creme-visage-84f07733.webp',0,'2026-11-08 13:25:18'),
(5,'VERA WANG','Maquillage','CREM','VB','TEST\r\nTEST\r\nTEST','18',50.00,45,'selecon-2776b31e.webp',25,'2026-11-08 13:25:15'),
(9,'Creme visage','Maquillage','CREM','VB','qsdfghj, sdfgbn, xcvbn, ertyu et ertghyjcvbnertyhjdfghjdfg','18',80.00,0,'creme-visage-280de2e1.webp',16,'2026-11-08 13:25:12'),
(10,'Luminous Silk','Maquillage Visage','Fond de Teint','Armani','Le meilleur de la categorie maquillage visage. Luminous Silk par Huda Beauty vous offre une qualite exceptionnelle.','Tous les ages',134.89,161,'luminous-silk-10.jpg',10,NULL),
(11,'Matte Cover','Maquillage Visage','Anticernes','LOreal','Le meilleur de la categorie maquillage visage. Matte Cover par The Ordinary vous offre une qualite exceptionnelle.','Adultes',270.41,41,'matte-cover-11.jpg',0,NULL),
(12,'Glow Filter','Maquillage Visage','Poudre',NULL,'Le meilleur de la categorie maquillage visage. Glow Filter par KIKO vous offre une qualite exceptionnelle.','Tous les ages',284.30,0,'glow-filter-12.jpg',0,NULL),
(13,'Perfect Base','Maquillage Visage','Fond de Teint',NULL,'Le meilleur de la categorie maquillage visage. Perfect Base par Dior vous offre une qualite exceptionnelle.','Adultes',314.66,12,'perfect-base-4f3b0a90.webp',10,NULL),
(14,'Infaillible','Maquillage Visage','Anticernes','LOreal','Le meilleur de la categorie maquillage visage. Infaillible par Mac vous offre une qualite exceptionnelle.','Adultes',273.31,38,'infaillible-14.jpg',20,'2026-11-08 10:58:32'),
(15,'Fit Me','Maquillage Visage','Poudre','Maybelline','Le meilleur de la categorie maquillage visage. Fit Me par YSL vous offre une qualite exceptionnelle.','Tous les ages',125.71,113,'fit-me-15.jpg',15,NULL),
(16,'Superstay','Maquillage Visage','Fond de Teint','Maybelline','Le meilleur de la categorie maquillage visage. Superstay par LOreal vous offre une qualite exceptionnelle.','Tous les ages',295.51,66,'superstay-16.jpg',0,'2026-11-10 07:00:31'),
(17,'True Portrait','Maquillage Visage','Anticernes',NULL,'Le meilleur de la categorie maquillage visage. True Portrait par Chanel vous offre une qualite exceptionnelle.','Tous les ages',165.25,18,'true-portrait-17.jpg',0,'2026-11-08 10:57:26'),
(18,'Pro Filtr','Maquillage Visage','Poudre','Fenty Beauty','Le meilleur de la categorie maquillage visage. Pro Filtr par Maybelline vous offre une qualite exceptionnelle.','Adultes',161.16,168,'pro-filtr-93b2efff.webp',20,NULL),
(19,'Teint Idole','Maquillage Visage','Fond de Teint','Lancome','Le meilleur de la categorie maquillage visage. Teint Idole par Dior vous offre une qualite exceptionnelle.','Tous les ages',282.41,54,'teint-idole-19.jpg',10,NULL),
(20,'Lash Paradise','Maquillage Yeux','Mascara','LOreal','Le meilleur de la categorie maquillage yeux. Lash Paradise par NARS vous offre une qualite exceptionnelle.','Adultes',211.30,18,'lash-paradise-20.jpg',30,NULL),
(21,'Better Than Sex','Maquillage Yeux','Palette Fards','Too Faced','Le meilleur de la categorie maquillage yeux. Better Than Sex par Cerave vous offre une qualite exceptionnelle.','Adultes',67.16,2,'better-than-sex-21.jpg',10,'2026-11-10 07:00:27'),
(22,'Naked Palette','Maquillage Yeux','Eyeliner','Urban Decay','Le meilleur de la categorie maquillage yeux. Naked Palette par Dior vous offre une qualite exceptionnelle.','Adultes',271.03,68,'naked-palette-57dc1ff8.webp',10,NULL),
(23,'Tattoo Liner','Maquillage Yeux','Mascara',NULL,'Le meilleur de la categorie maquillage yeux. Tattoo Liner par YSL vous offre une qualite exceptionnelle.','Adultes',151.94,127,'tattoo-liner-23.jpg',0,NULL),
(24,'Rose Metals','Maquillage Yeux','Palette Fards',NULL,'Le meilleur de la categorie maquillage yeux. Rose Metals par Cerave vous offre une qualite exceptionnelle.','Tous les ages',64.27,104,'rose-metals-735171e3.webp',10,NULL),
(25,'Lash Sensational','Maquillage Yeux','Eyeliner','Maybelline','Le meilleur de la categorie maquillage yeux. Lash Sensational par NARS vous offre une qualite exceptionnelle.','Tous les ages',255.57,1,'lash-sensational-25.jpg',30,NULL),
(26,'Epic Ink','Maquillage Yeux','Mascara','NYX','Le meilleur de la categorie maquillage yeux. Epic Ink par LOreal vous offre une qualite exceptionnelle.','Adultes',128.45,0,'epic-ink-26.jpg',0,NULL),
(27,'Desert Dusk','Maquillage Yeux','Palette Fards','Huda Beauty','Le meilleur de la categorie maquillage yeux. Desert Dusk par Dior vous offre une qualite exceptionnelle.','Adultes',79.33,129,'desert-dusk-27.jpg',30,'2026-11-09 05:05:51'),
(28,'Soft Glam','Maquillage Yeux','Eyeliner','Anastasia Beverly Hills','Le meilleur de la categorie maquillage yeux. Soft Glam par Mac vous offre une qualite exceptionnelle.','Tous les ages',80.30,307,'soft-glam-24cb1ccc.webp',0,NULL),
(29,'Roller Lash','Maquillage Yeux','Mascara','Benefit','Le meilleur de la categorie maquillage yeux. Roller Lash par Dior vous offre une qualite exceptionnelle.','Adultes',177.18,108,'roller-lash-bd463e6a.webp',15,NULL),
(30,'Matte Revolution','Maquillage Levres','Rouge a Levres','Charlotte Tilbury','Le meilleur de la categorie maquillage levres. Matte Revolution par Huda Beauty vous offre une qualite exceptionnelle.','Adultes',334.85,36,'matte-revolution-30.jpg',30,NULL),
(31,'Super Stay Matte','Maquillage Levres','Gloss','Maybelline','Le meilleur de la categorie maquillage levres. Super Stay Matte par Huda Beauty vous offre une qualite exceptionnelle.','Adultes',159.35,171,'super-stay-matte-31.jpg',20,'2026-11-10 07:00:23'),
(32,'Lip Cheat','Maquillage Levres','Crayon Levres','Charlotte Tilbury','Le meilleur de la categorie maquillage levres. Lip Cheat par KIKO vous offre une qualite exceptionnelle.','Tous les ages',319.18,42,'lip-cheat-32.jpg',20,'2026-11-10 07:00:20'),
(33,'Gloss Bomb','Maquillage Levres','Rouge a Levres','Fenty Beauty','Le meilleur de la categorie maquillage levres. Gloss Bomb par The Ordinary vous offre une qualite exceptionnelle.','Tous les ages',271.90,86,'gloss-bomb-76c7e513.webp',0,NULL),
(34,'Rouge Velvet','Maquillage Levres','Gloss',NULL,'Le meilleur de la categorie maquillage levres. Rouge Velvet par LOreal vous offre une qualite exceptionnelle.','Adultes',256.01,42,'rouge-velvet-6930a9ae.webp',15,NULL),
(35,'Lip Injection','Maquillage Levres','Crayon Levres','Too Faced','Le meilleur de la categorie maquillage levres. Lip Injection par LOreal vous offre une qualite exceptionnelle.','Adultes',288.66,83,'lip-injection-35.jpg',10,NULL),
(36,'Cream Lip Stain','Maquillage Levres','Rouge a Levres','Sephora','Le meilleur de la categorie maquillage levres. Cream Lip Stain par Sephora vous offre une qualite exceptionnelle.','Adultes',207.63,121,'cream-lip-stain-c733a001.webp',0,NULL),
(37,'Retro Matte','Maquillage Levres','Gloss','Mac','Le meilleur de la categorie maquillage levres. Retro Matte par The Ordinary vous offre une qualite exceptionnelle.','Tous les ages',288.90,95,'retro-matte-37.jpg',15,NULL),
(38,'Color Sensational','Maquillage Levres','Crayon Levres','Maybelline','Le meilleur de la categorie maquillage levres. Color Sensational par Cerave vous offre une qualite exceptionnelle.','Tous les ages',86.03,375,'color-sensational-38.jpg',10,NULL),
(39,'Lip Glow','Maquillage Levres','Rouge a Levres','Dior','Le meilleur de la categorie maquillage levres. Lip Glow par Sephora vous offre une qualite exceptionnelle.','Adultes',104.83,159,'lip-glow-39.jpg',10,NULL),
(40,'Creme Desalterante','Soin Visage','Creme Hydratante',NULL,'Le meilleur de la categorie soin visage. Creme Desalterante par NARS vous offre une qualite exceptionnelle.','Adultes',73.32,75,'creme-desalterante-40.jpg',0,'2026-11-10 07:00:14'),
(41,'Serum Acide Hyaluronique','Soin Visage','Serum',NULL,'Le meilleur de la categorie soin visage. Serum Acide Hyaluronique par La Roche-Posay vous offre une qualite exceptionnelle.','Tous les ages',127.34,67,'serum-acide-hyaluronique-41.jpg',0,'2026-11-10 07:00:12'),
(42,'Gel Moussant','Soin Visage','Nettoyant',NULL,'Le meilleur de la categorie soin visage. Gel Moussant par Lancome vous offre une qualite exceptionnelle.','Adultes',127.87,73,'gel-moussant-42.jpg',20,'2026-11-10 07:00:09'),
(43,'Lotion Tonique','Soin Visage','Creme Hydratante',NULL,'Le meilleur de la categorie soin visage. Lotion Tonique par KIKO vous offre une qualite exceptionnelle.','Adultes',275.42,45,'lotion-tonique-43.jpg',0,'2026-11-10 07:00:06'),
(44,'Niacinamide 10','Soin Visage','Serum','The Ordinary','Le meilleur de la categorie soin visage. Niacinamide 10 par LOreal vous offre une qualite exceptionnelle.','Adultes',274.24,47,'niacinamide-10-44.jpg',10,NULL),
(45,'Serum Vitamine C','Soin Visage','Nettoyant',NULL,'Le meilleur de la categorie soin visage. Serum Vitamine C par NARS vous offre une qualite exceptionnelle.','Tous les ages',249.04,21,'serum-vitamine-c-45.jpg',10,NULL),
(46,'Eau Micellaire','Soin Visage','Creme Hydratante',NULL,'Le meilleur de la categorie soin visage. Eau Micellaire par KIKO vous offre une qualite exceptionnelle.','Tous les ages',200.74,38,'eau-micellaire-46.jpg',20,'2026-11-10 07:00:02'),
(47,'Creme Reparatrice','Soin Visage','Serum',NULL,'Le meilleur de la categorie soin visage. Creme Reparatrice par La Roche-Posay vous offre une qualite exceptionnelle.','Tous les ages',242.97,56,'creme-reparatrice-47.jpg',15,'2026-11-10 06:59:59'),
(48,'Baume Nettoyant','Soin Visage','Nettoyant',NULL,'Le meilleur de la categorie soin visage. Baume Nettoyant par KIKO vous offre une qualite exceptionnelle.','Tous les ages',73.84,155,'baume-nettoyant-48.jpg',30,'2026-11-10 06:59:57'),
(49,'Soin Anti-Rides','Soin Visage','Creme Hydratante',NULL,'Le meilleur de la categorie soin visage. Soin Anti-Rides par Lancome vous offre une qualite exceptionnelle.','Tous les ages',265.39,2,'soin-anti-rides-49.jpg',10,'2026-11-10 06:59:54'),
(50,'La Vie Est Belle','Parfums','Eau de Parfum','Lancome','Le meilleur de la categorie parfums. La Vie Est Belle par Fenty Beauty vous offre une qualite exceptionnelle.','Adultes',319.76,16,'la-vie-est-belle-50.jpg',15,'2026-11-10 06:59:51'),
(51,'Black Opium','Parfums','Brume Corporelle','YSL','Le meilleur de la categorie parfums. Black Opium par Sephora vous offre une qualite exceptionnelle.','Tous les ages',235.71,45,'black-opium-51.jpg',30,NULL),
(52,'Libre','Parfums','Coffret Parfum','YSL','Le meilleur de la categorie parfums. Libre par KIKO vous offre une qualite exceptionnelle.','Adultes',99.74,94,'libre-52.jpg',20,NULL),
(53,'Sauvage','Parfums','Eau de Parfum','Dior','Le meilleur de la categorie parfums. Sauvage par KIKO vous offre une qualite exceptionnelle.','Adultes',127.95,60,'sauvage-53.jpg',0,'2026-11-10 06:59:47'),
(54,'Baccarat Rouge','Parfums','Brume Corporelle','Maison Francis Kurkdjian','Le meilleur de la categorie parfums. Baccarat Rouge par YSL vous offre une qualite exceptionnelle.','Tous les ages',141.83,113,'baccarat-rouge-54.jpg',0,'2026-11-10 06:59:45'),
(55,'Good Girl','Parfums','Coffret Parfum','Carolina Herrera','Le meilleur de la categorie parfums. Good Girl par La Roche-Posay vous offre une qualite exceptionnelle.','Adultes',220.17,69,'good-girl-55.jpg',0,'2026-11-10 06:59:41'),
(56,'Alien','Parfums','Eau de Parfum','Mugler','Le meilleur de la categorie parfums. Alien par Mac vous offre une qualite exceptionnelle.','Tous les ages',174.49,31,'alien-56.jpg',0,'2026-11-10 06:59:39'),
(57,'Jadore','Parfums','Brume Corporelle','Dior','Le meilleur de la categorie parfums. Jadore par Sephora vous offre une qualite exceptionnelle.','Tous les ages',189.65,58,'jadore-57.jpg',15,'2026-11-10 06:59:36'),
(58,'Bleu de Chanel','Parfums','Coffret Parfum','Chanel','Le meilleur de la categorie parfums. Bleu de Chanel par Lancome vous offre une qualite exceptionnelle.','Tous les ages',301.96,18,'bleu-de-chanel-58.jpg',0,'2026-11-10 06:59:34'),
(59,'Scandal','Parfums','Eau de Parfum','Jean Paul Gaultier','Le meilleur de la categorie parfums. Scandal par KIKO vous offre une qualite exceptionnelle.','Adultes',111.95,57,'scandal-59.jpg',15,'2026-11-10 06:59:31'),
(60,'Shampoing Reparateur','Soin Cheveux','Shampoing',NULL,'Le meilleur de la categorie soin cheveux. Shampoing Reparateur par LOreal vous offre une qualite exceptionnelle.','Adultes',147.57,0,'shampoing-reparateur-60.jpg',15,'2026-11-10 06:59:29'),
(61,'Masque Keratine','Soin Cheveux','Masque Capillaire',NULL,'Le meilleur de la categorie soin cheveux. Masque Keratine par LOreal vous offre une qualite exceptionnelle.','Adultes',81.69,36,'masque-keratine-61.jpg',15,'2026-11-10 06:59:27'),
(62,'Huile Extraordinaire','Soin Cheveux','Serum Cheveux','LOreal','Le meilleur de la categorie soin cheveux. Huile Extraordinaire par Mac vous offre une qualite exceptionnelle.','Tous les ages',269.43,24,'huile-extraordinaire-62.jpg',10,'2026-11-10 06:59:25'),
(63,'Serum Anti-Chute','Soin Cheveux','Shampoing',NULL,'Le meilleur de la categorie soin cheveux. Serum Anti-Chute par YSL vous offre une qualite exceptionnelle.','Tous les ages',330.09,19,'serum-anti-chute-63.jpg',0,'2026-11-10 06:59:22'),
(64,'Shampoing Sans Sulfate','Soin Cheveux','Masque Capillaire',NULL,'Le meilleur de la categorie soin cheveux. Shampoing Sans Sulfate par Dior vous offre une qualite exceptionnelle.','Tous les ages',69.04,152,'shampoing-sans-sulfate-64.jpg',30,'2026-11-10 06:59:20'),
(65,'Soin Demelant','Soin Cheveux','Serum Cheveux',NULL,'Le meilleur de la categorie soin cheveux. Soin Demelant par The Ordinary vous offre une qualite exceptionnelle.','Tous les ages',232.27,37,'soin-demelant-65.jpg',20,'2026-11-10 06:59:19'),
(66,'Masque Argan','Soin Cheveux','Shampoing',NULL,'Le meilleur de la categorie soin cheveux. Masque Argan par YSL vous offre une qualite exceptionnelle.','Adultes',134.32,78,'masque-argan-66.jpg',0,'2026-11-10 06:59:17'),
(67,'Creme Boucles','Soin Cheveux','Masque Capillaire',NULL,'Le meilleur de la categorie soin cheveux. Creme Boucles par Fenty Beauty vous offre une qualite exceptionnelle.','Tous les ages',118.88,74,'creme-boucles-67.jpg',0,'2026-11-10 06:59:15'),
(68,'Shampoing Sec','Soin Cheveux','Serum Cheveux',NULL,'Le meilleur de la categorie soin cheveux. Shampoing Sec par LOreal vous offre une qualite exceptionnelle.','Adultes',203.10,56,'shampoing-sec-68.jpg',0,'2026-11-10 06:59:12'),
(69,'Huile de Ricin','Soin Cheveux','Shampoing',NULL,'Le meilleur de la categorie soin cheveux. Huile de Ricin par Maybelline vous offre une qualite exceptionnelle.','Tous les ages',239.03,19,'huile-de-ricin-69.jpg',0,'2026-11-10 06:59:10'),
(70,'Vernis Rouge Classique','Ongles','Vernis Classique',NULL,'Le meilleur de la categorie ongles. Vernis Rouge Classique par YSL vous offre une qualite exceptionnelle.','Adultes',296.52,98,'vernis-rouge-classique-70.jpg',15,'2026-11-10 06:59:08'),
(71,'Top Coat Brillance','Ongles','Vernis Gel',NULL,'Le meilleur de la categorie ongles. Top Coat Brillance par Sephora vous offre une qualite exceptionnelle.','Tous les ages',309.32,11,'top-coat-brillance-71.jpg',10,'2026-11-10 06:59:05'),
(72,'Durcisseur','Ongles','Soin des Ongles',NULL,'Le meilleur de la categorie ongles. Durcisseur par La Roche-Posay vous offre une qualite exceptionnelle.','Adultes',210.21,40,'durcisseur-72.jpg',0,'2026-11-10 06:58:59'),
(73,'Vernis Nude','Ongles','Vernis Classique',NULL,'Le meilleur de la categorie ongles. Vernis Nude par Chanel vous offre une qualite exceptionnelle.','Tous les ages',75.06,488,'vernis-nude-73.jpg',0,'2026-11-10 06:58:57'),
(74,'Base Coat','Ongles','Vernis Gel',NULL,'Le meilleur de la categorie ongles. Base Coat par NARS vous offre une qualite exceptionnelle.','Tous les ages',226.31,10,'base-coat-74.jpg',0,'2026-11-10 06:58:55'),
(75,'Vernis Noir Profond','Ongles','Soin des Ongles',NULL,'Le meilleur de la categorie ongles. Vernis Noir Profond par YSL vous offre une qualite exceptionnelle.','Tous les ages',61.87,265,'vernis-noir-profond-75.jpg',0,'2026-11-10 06:58:53'),
(76,'Huile Cuticules','Ongles','Vernis Classique',NULL,'Le meilleur de la categorie ongles. Huile Cuticules par Mac vous offre une qualite exceptionnelle.','Adultes',212.09,26,'huile-cuticules-76.jpg',15,'2026-11-10 06:58:51'),
(77,'Dissolvant Doux','Ongles','Vernis Gel',NULL,'Le meilleur de la categorie ongles. Dissolvant Doux par NARS vous offre une qualite exceptionnelle.','Adultes',295.57,42,'dissolvant-doux-77.jpg',20,'2026-11-10 06:58:49'),
(78,'Vernis Paillete','Ongles','Soin des Ongles',NULL,'Le meilleur de la categorie ongles. Vernis Paillete par Huda Beauty vous offre une qualite exceptionnelle.','Tous les ages',72.03,322,'vernis-paillete-78.jpg',10,'2026-11-10 06:58:46'),
(79,'Soin Reparateur','Ongles','Vernis Classique',NULL,'Le meilleur de la categorie ongles. Soin Reparateur par Mac vous offre une qualite exceptionnelle.','Adultes',302.67,19,'soin-reparateur-79.jpg',0,'2026-11-10 06:58:44'),
(80,'Beauty Blender','Accessoires','Pinceaux','Beautyblender','Le meilleur de la categorie accessoires. Beauty Blender par Huda Beauty vous offre une qualite exceptionnelle.','Adultes',158.52,132,'beauty-blender-80-c.jpg',20,'2026-11-10 06:58:36'),
(81,'Kit Pinceaux Yeux','Accessoires','Eponges',NULL,'Le meilleur de la categorie accessoires. Kit Pinceaux Yeux par Cerave vous offre une qualite exceptionnelle.','Adultes',79.69,156,'kit-pinceaux-yeux-81-c.jpg',0,'2026-11-10 06:58:39'),
(82,'Trousse Voyage','Accessoires','Trousses',NULL,'Le meilleur de la categorie accessoires. Trousse Voyage par KIKO vous offre une qualite exceptionnelle.','Adultes',127.73,126,'trousse-voyage-82-c.jpg',0,'2026-11-10 06:58:41'),
(83,'Pinceau Fond de Teint','Accessoires','Pinceaux',NULL,'Le meilleur de la categorie accessoires. Pinceau Fond de Teint par Huda Beauty vous offre une qualite exceptionnelle.','Tous les ages',115.87,109,'pinceau-fond-de-teint-83-c.jpg',0,'2026-11-10 06:58:30'),
(84,'Eponge Maquillage','Accessoires','Eponges',NULL,'Le meilleur de la categorie accessoires. Eponge Maquillage par YSL vous offre une qualite exceptionnelle.','Tous les ages',306.42,21,'eponge-maquillage-d8e3345a.webp',30,NULL),
(85,'Pinceau Poudre','Accessoires','Trousses',NULL,'Le meilleur de la categorie accessoires. Pinceau Poudre par Huda Beauty vous offre une qualite exceptionnelle.','Tous les ages',246.33,44,'pinceau-poudre-7b97fe2f.webp',10,NULL),
(86,'Nettoyant Pinceaux','Accessoires','Pinceaux',NULL,'Le meilleur de la categorie accessoires. Nettoyant Pinceaux par Maybelline vous offre une qualite exceptionnelle.','Tous les ages',303.69,6,'nettoyant-pinceaux-67e57d58.webp',15,NULL),
(87,'Pinceau Highlighter','Accessoires','Eponges',NULL,'Le meilleur de la categorie accessoires. Pinceau Highlighter par La Roche-Posay vous offre une qualite exceptionnelle.','Adultes',292.16,61,'pinceau-highlighter-7dcbaa33.webp',0,NULL),
(88,'Trousse Transparente','Accessoires','Trousses',NULL,'Le meilleur de la categorie accessoires. Trousse Transparente par Huda Beauty vous offre une qualite exceptionnelle.','Tous les ages',63.47,297,'trousse-transparente-19ced975.webp',15,NULL),
(89,'Recourbe-cils','Accessoires','Pinceaux',NULL,'Le meilleur de la categorie accessoires. Recourbe-cils par LOreal vous offre une qualite exceptionnelle.','Tous les ages',201.13,28,'recourbe-cils-9c090309.webp',30,NULL),
(90,'Lait Corps Nourrissant','Soin Corps','Lait Hydratant',NULL,'Le meilleur de la categorie soin corps. Lait Corps Nourrissant par YSL vous offre une qualite exceptionnelle.','Adultes',161.65,78,'lait-corps-nourrissant-90.jpg',15,'2026-11-10 06:58:26'),
(91,'Gommage au Cafe','Soin Corps','Gommage',NULL,'Le meilleur de la categorie soin corps. Gommage au Cafe par NARS vous offre une qualite exceptionnelle.','Tous les ages',347.99,18,'gommage-au-cafe-91.jpg',15,'2026-11-10 06:58:24'),
(92,'Creme Mains Karite','Soin Corps','Creme Mains',NULL,'Le meilleur de la categorie soin corps. Creme Mains Karite par Lancome vous offre une qualite exceptionnelle.','Adultes',332.29,16,'creme-mains-karite-92.jpg',0,'2026-11-10 06:58:21'),
(93,'Beurre Corporel','Soin Corps','Lait Hydratant',NULL,'Le meilleur de la categorie soin corps. Beurre Corporel par Chanel vous offre une qualite exceptionnelle.','Tous les ages',221.66,24,'beurre-corporel-93.jpg',20,'2026-11-10 06:58:18'),
(94,'Gel Douche Surgras','Soin Corps','Gommage',NULL,'Le meilleur de la categorie soin corps. Gel Douche Surgras par Cerave vous offre une qualite exceptionnelle.','Tous les ages',136.04,28,'gel-douche-surgras-94.jpg',20,NULL),
(95,'Huile Seche','Soin Corps','Creme Mains',NULL,'Le meilleur de la categorie soin corps. Huile Seche par The Ordinary vous offre une qualite exceptionnelle.','Adultes',195.23,57,'huile-seche-95.jpg',10,'2026-11-10 06:58:16'),
(96,'Gommage Sucre','Soin Corps','Lait Hydratant',NULL,'Le meilleur de la categorie soin corps. Gommage Sucre par KIKO vous offre une qualite exceptionnelle.','Tous les ages',178.63,75,'gommage-sucre-96.jpg',0,'2026-11-10 06:58:13'),
(97,'Lotion Reparatrice','Soin Corps','Gommage',NULL,'Le meilleur de la categorie soin corps. Lotion Reparatrice par Fenty Beauty vous offre une qualite exceptionnelle.','Adultes',62.80,185,'lotion-reparatrice-97.jpg',15,'2026-11-10 06:58:11'),
(98,'Baume Corps','Soin Corps','Creme Mains',NULL,'Le meilleur de la categorie soin corps. Baume Corps par Sephora vous offre une qualite exceptionnelle.','Adultes',261.74,41,'baume-corps-98.jpg',10,'2026-11-10 06:58:09'),
(99,'Creme Pieds','Soin Corps','Lait Hydratant',NULL,'Le meilleur de la categorie soin corps. Creme Pieds par Lancome vous offre une qualite exceptionnelle.','Adultes',271.63,23,'creme-pieds-99.jpg',0,'2026-11-10 06:58:06'),
(100,'Anthelios UVmune','Solaire','Ecran Solaire','La Roche-Posay','Le meilleur de la categorie solaire. Anthelios UVmune par Cerave vous offre une qualite exceptionnelle.','Tous les ages',97.91,120,'anthelios-uvmune-100.jpg',0,'2026-11-10 06:58:03'),
(101,'Photoderm Max','Solaire','Apres-soleil','Bioderma','Le meilleur de la categorie solaire. Photoderm Max par KIKO vous offre une qualite exceptionnelle.','Tous les ages',308.01,3,'photoderm-max-101.jpg',15,'2026-11-10 06:58:01'),
(102,'Lait Apres-Soleil','Solaire','Autobronzant',NULL,'Le meilleur de la categorie solaire. Lait Apres-Soleil par KIKO vous offre une qualite exceptionnelle.','Tous les ages',238.97,32,'lait-apres-soleil-102.jpg',0,'2026-11-10 06:57:58'),
(103,'Brume Solaire','Solaire','Ecran Solaire',NULL,'Le meilleur de la categorie solaire. Brume Solaire par LOreal vous offre une qualite exceptionnelle.','Adultes',315.01,12,'brume-solaire-103.jpg',10,'2026-11-10 06:57:56'),
(104,'Mousse Autobronzante','Solaire','Apres-soleil',NULL,'Le meilleur de la categorie solaire. Mousse Autobronzante par Dior vous offre une qualite exceptionnelle.','Tous les ages',214.66,20,'mousse-autobronzante-104.jpg',0,'2026-11-10 06:57:53'),
(105,'Creme Solaire Teintee','Solaire','Autobronzant',NULL,'Le meilleur de la categorie solaire. Creme Solaire Teintee par Fenty Beauty vous offre une qualite exceptionnelle.','Tous les ages',113.01,123,'creme-solaire-teintee-105.jpg',0,'2026-11-10 06:57:50'),
(106,'Gouttes Autobronzantes','Solaire','Ecran Solaire',NULL,'Le meilleur de la categorie solaire. Gouttes Autobronzantes par The Ordinary vous offre une qualite exceptionnelle.','Adultes',300.61,25,'gouttes-autobronzantes-106.jpg',0,'2026-11-10 06:57:45'),
(107,'Gel Apaisant Aloe Vera','Solaire','Apres-soleil',NULL,'Le meilleur de la categorie solaire. Gel Apaisant Aloe Vera par Chanel vous offre une qualite exceptionnelle.','Adultes',186.50,47,'gel-apaisant-aloe-vera-7ba3418f.webp',20,NULL),
(108,'Stick Solaire','Solaire','Autobronzant',NULL,'Le meilleur de la categorie solaire. Stick Solaire par Fenty Beauty vous offre une qualite exceptionnelle.','Tous les ages',253.65,35,'stick-solaire-219b588e.webp',0,NULL),
(109,'Huile Solaire','Solaire','Ecran Solaire',NULL,'Le meilleur de la categorie solaire. Huile Solaire par Mac vous offre une qualite exceptionnelle.','Adultes',140.34,116,'huile-solaire-19a31392.webp',0,NULL),
(210,'DD','Maquillage Levres','CREM','VB','QSD','18',50.00,68,'dd-14e0a713.webp',0,'2026-11-08 10:51:47'),
(215,'EE','Ongles','CREM','EE',NULL,'18',250.00,94,'ee-988cc455.webp',22,'2026-11-08 10:51:41'),
(219,'slower soul','Parfums','boody','THE ROSE','An homage to the velvety embrace of a bouquet of roses—heady with hints of cool green and petals as cool as silk. This lush exuberance captures the essence of a rose, from petal to stem, opening on ripe notes of red berries, followed by a fresh whiff of geranium, the rich floral character of rose absolute',NULL,50.00,99,'slower-soul-326466ec.webp',10,NULL);
/*!40000 ALTER TABLE `produits` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `images_produits` WRITE;
/*!40000 ALTER TABLE `images_produits` DISABLE KEYS */;
INSERT INTO `images_produits` VALUES
(5,9,'creme-visage-7201701c.webp',0,1),
(6,9,'creme-visage-193c84ee.webp',0,2),
(7,9,'creme-visage-328d18da.webp',0,3),
(8,9,'creme-visage-7bbac553.webp',0,4),
(9,9,'creme-visage-76e1b0c5.webp',0,5),
(10,9,'creme-visage-e7ff0885.webp',0,6),
(11,5,'vera-wang-08b6eaea.webp',0,1),
(12,5,'vera-wang-67958715.webp',0,2),
(13,5,'vera-wang-fa6c40a5.webp',0,3),
(14,5,'vera-wang-2e947805.webp',0,4),
(15,210,'dd-e5873941.webp',0,1),
(16,219,'slower-soul-97d18116.jpg',0,1),
(17,219,'slower-soul-82aa4cfb.webp',0,2),
(18,219,'slower-soul-8c494428.webp',0,3);
/*!40000 ALTER TABLE `images_produits` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `variantes_produits` WRITE;
/*!40000 ALTER TABLE `variantes_produits` DISABLE KEYS */;
INSERT INTO `variantes_produits` VALUES
(9,9,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,0),
(10,9,NULL,'#f11f04',NULL,NULL,NULL,NULL,NULL,0),
(11,9,NULL,'#000000',NULL,NULL,NULL,NULL,NULL,0),
(12,5,NULL,'#0b0a0a',NULL,NULL,NULL,NULL,NULL,0),
(13,5,NULL,'#ff1e00','L',1,NULL,NULL,NULL,0),
(14,5,NULL,'#b5736a','XL',4,25,32,NULL,45),
(15,210,NULL,'#ffffff','L',NULL,NULL,NULL,NULL,34),
(16,210,NULL,'#ffffff','XL',NULL,NULL,NULL,NULL,25),
(17,210,NULL,'#ffffff','XXL',NULL,NULL,NULL,NULL,9),
(20,215,NULL,'#e61b00','L',NULL,NULL,75,NULL,44),
(21,215,NULL,'#eb1b00','X',NULL,NULL,36,NULL,16),
(22,215,NULL,'#b5736a','XX',NULL,NULL,1,NULL,34),
(605,3,NULL,NULL,NULL,50,NULL,NULL,188.00,28),
(606,3,NULL,NULL,NULL,100,NULL,NULL,375.00,10),
(607,10,NULL,'#b9774f',NULL,NULL,NULL,NULL,NULL,21),
(608,10,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,57),
(609,10,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,44),
(610,10,NULL,'#8a5638',NULL,NULL,NULL,NULL,NULL,19),
(611,10,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,20),
(612,11,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,23),
(613,11,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,18),
(614,11,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,0),
(615,12,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,0),
(616,12,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,0),
(617,12,NULL,'#b9774f',NULL,NULL,NULL,NULL,NULL,0),
(618,12,NULL,'#8a5638',NULL,NULL,NULL,NULL,NULL,0),
(619,15,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,23),
(620,15,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,3),
(621,15,NULL,'#8a5638',NULL,NULL,NULL,NULL,NULL,27),
(622,15,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,60),
(623,16,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,19),
(624,16,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,29),
(625,16,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,18),
(626,18,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,26),
(627,18,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,31),
(628,18,NULL,'#f6dcc3',NULL,NULL,NULL,NULL,NULL,52),
(629,18,NULL,'#b9774f',NULL,NULL,NULL,NULL,NULL,59),
(630,19,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,15),
(631,19,NULL,'#b9774f',NULL,NULL,NULL,NULL,NULL,19),
(632,19,NULL,'#d6a074',NULL,NULL,NULL,NULL,NULL,20),
(633,20,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,17),
(634,20,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,1),
(635,21,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,1),
(636,21,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,1),
(637,22,NULL,'#c9a68f',NULL,NULL,NULL,NULL,NULL,28),
(638,22,NULL,'#4b4048',NULL,NULL,NULL,NULL,NULL,30),
(639,22,NULL,'#d9a0a6',NULL,NULL,NULL,NULL,NULL,10),
(640,23,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,44),
(641,23,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,47),
(642,23,NULL,'#1b2a49',NULL,NULL,NULL,NULL,NULL,36),
(643,24,NULL,'#c9a68f',NULL,NULL,NULL,NULL,NULL,60),
(644,24,NULL,'#4b4048',NULL,NULL,NULL,NULL,NULL,2),
(645,24,NULL,'#d9a0a6',NULL,NULL,NULL,NULL,NULL,42),
(646,25,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,1),
(647,25,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,0),
(648,26,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,0),
(649,26,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,0),
(650,26,NULL,'#1b2a49',NULL,NULL,NULL,NULL,NULL,0),
(651,27,NULL,'#c9a68f',NULL,NULL,NULL,NULL,NULL,0),
(652,27,NULL,'#4b4048',NULL,NULL,NULL,NULL,NULL,38),
(653,27,NULL,'#d9a0a6',NULL,NULL,NULL,NULL,NULL,91),
(654,28,NULL,'#c9a68f',NULL,NULL,NULL,NULL,NULL,98),
(655,28,NULL,'#4b4048',NULL,NULL,NULL,NULL,NULL,108),
(656,28,NULL,'#d9a0a6',NULL,NULL,NULL,NULL,NULL,101),
(657,29,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,59),
(658,29,NULL,'#4a3425',NULL,NULL,NULL,NULL,NULL,49),
(659,30,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,13),
(660,30,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,6),
(661,30,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,9),
(662,30,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,8),
(663,31,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,0),
(664,31,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,24),
(665,31,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,53),
(666,31,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,35),
(667,31,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,24),
(668,31,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,35),
(669,32,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,5),
(670,32,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,9),
(671,32,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,6),
(672,32,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,0),
(673,32,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,14),
(674,32,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,8),
(675,33,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,14),
(676,33,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,20),
(677,33,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,22),
(678,33,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,26),
(679,33,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,4),
(680,34,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,21),
(681,34,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,10),
(682,34,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,0),
(683,34,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,11),
(684,35,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,2),
(685,35,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,23),
(686,35,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,21),
(687,35,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,15),
(688,35,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,22),
(689,36,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,26),
(690,36,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,27),
(691,36,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,24),
(692,36,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,30),
(693,36,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,14),
(694,37,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,12),
(695,37,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,18),
(696,37,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,28),
(697,37,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,16),
(698,37,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,21),
(699,38,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,110),
(700,38,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,44),
(701,38,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,74),
(702,38,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,0),
(703,38,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,62),
(704,38,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,85),
(705,39,NULL,'#8b1e3f',NULL,NULL,NULL,NULL,NULL,0),
(706,39,NULL,'#6b2d3a',NULL,NULL,NULL,NULL,NULL,47),
(707,39,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,55),
(708,39,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,20),
(709,39,NULL,'#d4756b',NULL,NULL,NULL,NULL,NULL,37),
(710,40,NULL,NULL,NULL,50,NULL,NULL,55.00,70),
(711,40,NULL,NULL,NULL,30,NULL,NULL,110.00,5),
(712,41,NULL,NULL,NULL,15,NULL,NULL,96.00,41),
(713,41,NULL,NULL,NULL,30,NULL,NULL,191.00,26),
(714,42,NULL,NULL,NULL,100,NULL,NULL,96.00,48),
(715,42,NULL,NULL,NULL,200,NULL,NULL,192.00,25),
(716,43,NULL,NULL,NULL,200,NULL,NULL,207.00,25),
(717,43,NULL,NULL,NULL,100,NULL,NULL,413.00,20),
(718,44,NULL,NULL,NULL,15,NULL,NULL,206.00,26),
(719,44,NULL,NULL,NULL,30,NULL,NULL,411.00,21),
(720,45,NULL,NULL,NULL,15,NULL,NULL,187.00,9),
(721,45,NULL,NULL,NULL,30,NULL,NULL,374.00,12),
(722,46,NULL,NULL,NULL,200,NULL,NULL,151.00,19),
(723,46,NULL,NULL,NULL,100,NULL,NULL,301.00,19),
(724,47,NULL,NULL,NULL,30,NULL,NULL,182.00,27),
(725,47,NULL,NULL,NULL,50,NULL,NULL,364.00,29),
(726,48,NULL,NULL,NULL,200,NULL,NULL,55.00,64),
(727,48,NULL,NULL,NULL,100,NULL,NULL,111.00,91),
(728,49,NULL,NULL,NULL,100,NULL,NULL,199.00,1),
(729,49,NULL,NULL,NULL,30,NULL,NULL,398.00,1),
(730,50,NULL,NULL,NULL,30,NULL,NULL,240.00,11),
(731,50,NULL,NULL,NULL,50,NULL,NULL,480.00,5),
(732,51,NULL,NULL,NULL,30,NULL,NULL,177.00,29),
(733,51,NULL,NULL,NULL,50,NULL,NULL,265.00,4),
(734,51,NULL,NULL,NULL,100,NULL,NULL,354.00,12),
(735,52,NULL,NULL,NULL,100,NULL,NULL,75.00,52),
(736,52,NULL,NULL,NULL,50,NULL,NULL,112.00,1),
(737,52,NULL,NULL,NULL,30,NULL,NULL,150.00,41),
(738,53,NULL,NULL,NULL,50,NULL,NULL,96.00,26),
(739,53,NULL,NULL,NULL,100,NULL,NULL,192.00,34),
(740,54,NULL,NULL,NULL,30,NULL,NULL,106.00,55),
(741,54,NULL,NULL,NULL,100,NULL,NULL,213.00,58),
(742,55,NULL,NULL,NULL,50,NULL,NULL,165.00,17),
(743,55,NULL,NULL,NULL,30,NULL,NULL,248.00,22),
(744,55,NULL,NULL,NULL,100,NULL,NULL,330.00,30),
(745,56,NULL,NULL,NULL,100,NULL,NULL,131.00,0),
(746,56,NULL,NULL,NULL,30,NULL,NULL,196.00,30),
(747,56,NULL,NULL,NULL,50,NULL,NULL,262.00,1),
(748,57,NULL,NULL,NULL,50,NULL,NULL,142.00,35),
(749,57,NULL,NULL,NULL,100,NULL,NULL,213.00,23),
(750,57,NULL,NULL,NULL,30,NULL,NULL,284.00,0),
(751,58,NULL,NULL,NULL,100,NULL,NULL,226.00,6),
(752,58,NULL,NULL,NULL,50,NULL,NULL,453.00,12),
(753,59,NULL,NULL,NULL,30,NULL,NULL,84.00,20),
(754,59,NULL,NULL,NULL,50,NULL,NULL,168.00,37),
(755,60,NULL,NULL,NULL,750,NULL,NULL,111.00,0),
(756,60,NULL,NULL,NULL,250,NULL,NULL,166.00,0),
(757,60,NULL,NULL,NULL,400,NULL,NULL,221.00,0),
(758,62,NULL,NULL,NULL,100,NULL,NULL,202.00,13),
(759,62,NULL,NULL,NULL,50,NULL,NULL,404.00,11),
(760,63,NULL,NULL,NULL,50,NULL,NULL,248.00,7),
(761,63,NULL,NULL,NULL,100,NULL,NULL,495.00,12),
(762,64,NULL,NULL,NULL,250,NULL,NULL,52.00,46),
(763,64,NULL,NULL,NULL,750,NULL,NULL,104.00,106),
(764,65,NULL,NULL,NULL,200,NULL,NULL,174.00,20),
(765,65,NULL,NULL,NULL,500,NULL,NULL,348.00,17),
(766,66,NULL,NULL,NULL,500,NULL,NULL,101.00,50),
(767,66,NULL,NULL,NULL,200,NULL,NULL,201.00,28),
(768,67,NULL,NULL,NULL,200,NULL,NULL,89.00,39),
(769,67,NULL,NULL,NULL,500,NULL,NULL,178.00,35),
(770,68,NULL,NULL,NULL,750,NULL,NULL,152.00,15),
(771,68,NULL,NULL,NULL,250,NULL,NULL,228.00,28),
(772,68,NULL,NULL,NULL,400,NULL,NULL,305.00,13),
(773,69,NULL,NULL,NULL,100,NULL,NULL,179.00,4),
(774,69,NULL,NULL,NULL,50,NULL,NULL,359.00,15),
(775,70,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,18),
(776,70,NULL,'#1b2a49',NULL,NULL,NULL,NULL,NULL,5),
(777,70,NULL,'#4b7f52',NULL,NULL,NULL,NULL,NULL,0),
(778,70,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,26),
(779,70,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,23),
(780,70,NULL,'#7b1530',NULL,NULL,NULL,NULL,NULL,12),
(781,70,NULL,'#f2e3d5',NULL,NULL,NULL,NULL,NULL,14),
(782,71,NULL,NULL,NULL,15,NULL,NULL,232.00,11),
(783,71,NULL,NULL,NULL,10,NULL,NULL,464.00,0),
(784,72,NULL,NULL,NULL,15,NULL,NULL,158.00,25),
(785,72,NULL,NULL,NULL,10,NULL,NULL,315.00,15),
(786,73,NULL,'#7b1530',NULL,NULL,NULL,NULL,NULL,98),
(787,73,NULL,'#f2e3d5',NULL,NULL,NULL,NULL,NULL,47),
(788,73,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,100),
(789,73,NULL,'#4b7f52',NULL,NULL,NULL,NULL,NULL,66),
(790,73,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,37),
(791,73,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,78),
(792,73,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,62),
(793,74,NULL,NULL,NULL,10,NULL,NULL,170.00,0),
(794,74,NULL,NULL,NULL,15,NULL,NULL,339.00,10),
(795,75,NULL,'#c1272d',NULL,NULL,NULL,NULL,NULL,103),
(796,75,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,54),
(797,75,NULL,'#f2e3d5',NULL,NULL,NULL,NULL,NULL,5),
(798,75,NULL,'#1b2a49',NULL,NULL,NULL,NULL,NULL,0),
(799,75,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,103),
(800,76,NULL,NULL,NULL,15,NULL,NULL,159.00,5),
(801,76,NULL,NULL,NULL,10,NULL,NULL,318.00,21),
(802,77,NULL,NULL,NULL,50,NULL,NULL,222.00,27),
(803,77,NULL,NULL,NULL,100,NULL,NULL,443.00,15),
(804,78,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,55),
(805,78,NULL,'#e79aa6',NULL,NULL,NULL,NULL,NULL,68),
(806,78,NULL,'#4b7f52',NULL,NULL,NULL,NULL,NULL,80),
(807,78,NULL,'#1b2a49',NULL,NULL,NULL,NULL,NULL,54),
(808,78,NULL,'#b5736a',NULL,NULL,NULL,NULL,NULL,65),
(809,79,NULL,NULL,NULL,15,NULL,NULL,227.00,11),
(810,79,NULL,NULL,NULL,10,NULL,NULL,454.00,8),
(811,80,NULL,'#f1c9cf',NULL,NULL,NULL,NULL,NULL,49),
(812,80,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,31),
(813,80,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,52),
(814,81,NULL,NULL,NULL,NULL,NULL,5,60.00,107),
(815,81,NULL,NULL,NULL,NULL,NULL,12,120.00,49),
(816,82,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,25),
(817,82,NULL,'#ffffff',NULL,NULL,NULL,NULL,NULL,44),
(818,82,NULL,'#b76e79',NULL,NULL,NULL,NULL,NULL,57),
(819,83,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,53),
(820,83,NULL,'#b76e79',NULL,NULL,NULL,NULL,NULL,0),
(821,83,NULL,'#f1c9cf',NULL,NULL,NULL,NULL,NULL,56),
(822,84,NULL,'#e9bf9a',NULL,NULL,NULL,NULL,NULL,9),
(823,84,NULL,'#f1c9cf',NULL,NULL,NULL,NULL,NULL,5),
(824,84,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,7),
(825,85,NULL,'#f1c9cf',NULL,NULL,NULL,NULL,NULL,10),
(826,85,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,17),
(827,85,NULL,'#b76e79',NULL,NULL,NULL,NULL,NULL,17),
(828,86,NULL,NULL,NULL,100,NULL,NULL,228.00,1),
(829,86,NULL,NULL,NULL,200,NULL,NULL,456.00,5),
(830,87,NULL,'#b76e79',NULL,NULL,NULL,NULL,NULL,18),
(831,87,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,30),
(832,87,NULL,'#f1c9cf',NULL,NULL,NULL,NULL,NULL,13),
(833,88,NULL,'#111111',NULL,NULL,NULL,NULL,NULL,116),
(834,88,NULL,'#b76e79',NULL,NULL,NULL,NULL,NULL,108),
(835,88,NULL,'#ffffff',NULL,NULL,NULL,NULL,NULL,73),
(836,90,NULL,NULL,NULL,200,NULL,NULL,121.00,38),
(837,90,NULL,NULL,NULL,400,NULL,NULL,242.00,40),
(838,91,NULL,NULL,NULL,NULL,350,NULL,261.00,9),
(839,91,NULL,NULL,NULL,NULL,200,NULL,522.00,9),
(840,92,NULL,NULL,NULL,100,NULL,NULL,249.00,11),
(841,92,NULL,NULL,NULL,50,NULL,NULL,498.00,5),
(842,93,NULL,NULL,NULL,NULL,150,NULL,166.00,24),
(843,93,NULL,NULL,NULL,NULL,250,NULL,332.00,0),
(844,96,NULL,NULL,NULL,NULL,200,NULL,134.00,43),
(845,96,NULL,NULL,NULL,NULL,350,NULL,268.00,32),
(846,97,NULL,NULL,NULL,200,NULL,NULL,47.00,91),
(847,97,NULL,NULL,NULL,400,NULL,NULL,94.00,94),
(848,98,NULL,NULL,NULL,NULL,150,NULL,196.00,30),
(849,98,NULL,NULL,NULL,NULL,250,NULL,393.00,11),
(850,99,NULL,NULL,NULL,50,NULL,NULL,204.00,2),
(851,99,NULL,NULL,NULL,100,NULL,NULL,407.00,21),
(852,100,NULL,NULL,'SPF50',200,NULL,NULL,73.00,5),
(853,100,NULL,NULL,'SPF30',100,NULL,NULL,110.00,1),
(854,100,NULL,NULL,'SPF50',50,NULL,NULL,147.00,114),
(855,101,NULL,NULL,'SPF30',100,NULL,NULL,231.00,1),
(856,101,NULL,NULL,'SPF50',50,NULL,NULL,347.00,1),
(857,101,NULL,NULL,'SPF50',200,NULL,NULL,462.00,1),
(858,102,NULL,NULL,NULL,300,NULL,NULL,179.00,5),
(859,102,NULL,NULL,NULL,150,NULL,NULL,358.00,27),
(860,105,NULL,NULL,'SPF50',50,NULL,NULL,85.00,46),
(861,105,NULL,NULL,'SPF30',100,NULL,NULL,127.00,20),
(862,105,NULL,NULL,'SPF50',100,NULL,NULL,170.00,57),
(863,106,NULL,'#c68642',NULL,NULL,NULL,NULL,NULL,5),
(864,106,NULL,'#e0b48a',NULL,NULL,NULL,NULL,NULL,12),
(865,106,NULL,'#8d5524',NULL,NULL,NULL,NULL,NULL,8),
(866,107,NULL,NULL,NULL,300,NULL,NULL,140.00,45),
(867,107,NULL,NULL,NULL,150,NULL,NULL,280.00,2),
(868,108,NULL,NULL,'SPF30',NULL,15,NULL,190.00,15),
(869,108,NULL,NULL,'SPF50',NULL,15,NULL,380.00,20),
(870,109,NULL,NULL,'SPF30',100,NULL,NULL,105.00,34),
(871,109,NULL,NULL,'SPF50',200,NULL,NULL,158.00,25),
(872,109,NULL,NULL,'SPF50',100,NULL,NULL,211.00,57),
(876,219,NULL,NULL,NULL,100,NULL,NULL,50.00,49),
(877,219,NULL,NULL,NULL,300,NULL,NULL,100.00,50);
/*!40000 ALTER TABLE `variantes_produits` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `packs` WRITE;
/*!40000 ALTER TABLE `packs` DISABLE KEYS */;
INSERT INTO `packs` VALUES
(1,'Pack Soirée Glamour','Le pack parfait pour vos soirées: Rouge à lèvres + Mascara.','pack-soiree-glamour-ac0ee8ab.jpg',150.00,1,'2026-11-06 04:50:24','#676767','#FFFFFF','Voir le pack'),
(13,'QUEEN PACK','BEST','queen-pack-91e04668.jpg',200.00,1,'2026-11-06 15:40:59','#f3dbdb','#ffffff','Voir le pack'),
(14,'PACK DRAWCH',NULL,'pack-drawch-a08b3354.webp',300.00,1,'2026-11-06 15:50:20','#060b10','#FFFFFF','Voir le pack'),
(15,'PACK MACHI DYAL DRAWCH',NULL,'pack-machi-dyal-drawch-12de1d83.jpg',50.00,1,'2026-11-06 15:51:50','#ffffff','#000000','Voir le pack'),
(16,'PACK ZWIN',NULL,'pack-zwin-1c822910.webp',200.00,1,'2026-11-07 18:14:56','#f1d5b0','#ffffff','Voir le pack');
/*!40000 ALTER TABLE `packs` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `pack_produit` WRITE;
/*!40000 ALTER TABLE `pack_produit` DISABLE KEYS */;
INSERT INTO `pack_produit` VALUES
(1,1,1,1),
(2,1,2,1),
(26,16,104,1),
(27,16,61,1),
(28,14,95,1),
(29,14,103,1),
(30,13,103,1),
(31,16,13,1),
(32,15,94,1);
/*!40000 ALTER TABLE `pack_produit` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `publicites` WRITE;
/*!40000 ALTER TABLE `publicites` DISABLE KEYS */;
INSERT INTO `publicites` VALUES
(1,'QUEEN - GIFTS FOR ALL','queen-gifts-for-all-8c5bdd4e.png',0,NULL),
(2,'QUEEN - POROMOTION','queen-chrismas-offers-c593abb2.png',30,74),
(3,'QUEEN - Des Promotions execeptionnelles tout l\'année','queen-des-promotions-execeptionnelles-to-7e3e78bf.png',0,NULL);
/*!40000 ALTER TABLE `publicites` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `annonces_promo` WRITE;
/*!40000 ALTER TABLE `annonces_promo` DISABLE KEYS */;
/*!40000 ALTER TABLE `annonces_promo` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `usps` WRITE;
/*!40000 ALTER TABLE `usps` DISABLE KEYS */;
/*!40000 ALTER TABLE `usps` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `parametres_header` WRITE;
/*!40000 ALTER TABLE `parametres_header` DISABLE KEYS */;
INSERT INTO `parametres_header` VALUES
(1,'QUEEN-Cosmetics','#000000','#ffffff',1);
/*!40000 ALTER TABLE `parametres_header` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `parametres_theme` WRITE;
/*!40000 ALTER TABLE `parametres_theme` DISABLE KEYS */;
INSERT INTO `parametres_theme` VALUES
(9,'{\"nav_bg\":\"#ffffff\",\"nav_text\":\"#5a4150\",\"footer_bg\":\"#000000\",\"footer_text\":\"#ffffff\",\"page_bg\":\"#f9f3f2\",\"accent\":\"#735a65\",\"font_heading\":\"lora\",\"font_body\":\"lora\",\"card_bg\":\"#ffffff\",\"card_radius\":24,\"card_shadow\":\"soft\",\"card_border\":true,\"price_color\":null,\"badge_promo\":\"#d3261c\",\"badge_out\":\"#e8261c\",\"button_style\":\"pill\",\"site_width\":\"normal\",\"banner_height\":\"normal\",\"logo\":null}');
/*!40000 ALTER TABLE `parametres_theme` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `liens_service` WRITE;
/*!40000 ALTER TABLE `liens_service` DISABLE KEYS */;
INSERT INTO `liens_service` VALUES
(3,NULL,NULL,'https://www.instagram.com/',NULL,NULL);
/*!40000 ALTER TABLE `liens_service` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_utilisateurs_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_01_01_000001_create_queen_tables',1),
(5,'2026_01_01_000002_create_personal_access_tokens_table',1),
(6,'2026_11_05_000001_create_top_bars_tables',2),
(7,'2026_11_06_000001_add_product_variants_gallery_favorites',3),
(8,'2026_11_07_000001_create_liens_service_table',4),
(9,'2026_11_07_000002_add_instagram_to_liens_service',5),
(10,'2026_11_07_000003_add_pack_customization_and_orders',6),
(11,'2026_11_07_000004_create_reclamations_table',7),
(12,'2026_11_08_000001_add_soft_delete_to_produits',8),
(13,'2026_11_08_000002_add_prix_to_variantes_produits',9),
(14,'2026_11_09_000001_create_parametres_theme_table',10);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

