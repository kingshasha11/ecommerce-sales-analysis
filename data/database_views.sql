-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 12 mars 2026 à 10:52
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `olist_ecommerce`
--

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `fact_sales`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `fact_sales` (
`order_id` varchar(50)
,`customer_id` varchar(50)
,`order_purchase_timestamp` datetime
,`order_month` varchar(7)
,`total_revenue` decimal(33,2)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `vw_sales_analysis`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `vw_sales_analysis` (
`order_id` varchar(50)
,`customer_id` varchar(50)
,`customer_city` varchar(100)
,`customer_state` varchar(10)
,`order_purchase_timestamp` datetime
,`order_year` int(4)
,`order_month` int(2)
,`product_id` varchar(50)
,`product_category_name` varchar(100)
,`price` decimal(10,2)
,`freight_value` decimal(10,2)
,`total_price` decimal(11,2)
);

-- --------------------------------------------------------

--
-- Structure de la vue `fact_sales`
--
DROP TABLE IF EXISTS `fact_sales`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `fact_sales`  AS SELECT `o`.`order_id` AS `order_id`, `o`.`customer_id` AS `customer_id`, `o`.`order_purchase_timestamp` AS `order_purchase_timestamp`, date_format(`o`.`order_purchase_timestamp`,'%Y-%m') AS `order_month`, sum(`oi`.`price` + `oi`.`freight_value`) AS `total_revenue` FROM (`orders` `o` join `order_items` `oi` on(`o`.`order_id` = `oi`.`order_id`)) WHERE `o`.`order_status` = 'delivered' GROUP BY `o`.`order_id`, `o`.`customer_id`, `o`.`order_purchase_timestamp`, date_format(`o`.`order_purchase_timestamp`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Structure de la vue `vw_sales_analysis`
--
DROP TABLE IF EXISTS `vw_sales_analysis`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sales_analysis`  AS SELECT `o`.`order_id` AS `order_id`, `o`.`customer_id` AS `customer_id`, `c`.`customer_city` AS `customer_city`, `c`.`customer_state` AS `customer_state`, `o`.`order_purchase_timestamp` AS `order_purchase_timestamp`, year(`o`.`order_purchase_timestamp`) AS `order_year`, month(`o`.`order_purchase_timestamp`) AS `order_month`, `oi`.`product_id` AS `product_id`, `p`.`product_category_name` AS `product_category_name`, `oi`.`price` AS `price`, `oi`.`freight_value` AS `freight_value`, `oi`.`price`+ `oi`.`freight_value` AS `total_price` FROM (((`orders` `o` join `order_items` `oi` on(`o`.`order_id` = `oi`.`order_id`)) join `products` `p` on(`oi`.`product_id` = `p`.`product_id`)) join `customers` `c` on(`o`.`customer_id` = `c`.`customer_id`)) WHERE `o`.`order_status` = 'delivered' ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
