CREATE TABLE IF NOT EXISTS `suppliers` (
	`supplier_id` INTEGER NOT NULL AUTO_INCREMENT UNIQUE,
	`supplier_name` VARCHAR(100) NOT NULL,
	`phone` VARCHAR(20) NOT NULL,
	`address` VARCHAR(100) NOT NULL,
	PRIMARY KEY(`supplier_id`)
);

CREATE TABLE IF NOT EXISTS `products` (
	`product_id` INTEGER NOT NULL AUTO_INCREMENT UNIQUE,
	`product_name` VARCHAR(100) NOT NULL,
	`manufacturer` VARCHAR(100) NOT NULL,
	`model` VARCHAR(100) NOT NULL,
	`price` DECIMAL(2) NOT NULL,
	`supplier_id` INTEGER NOT NULL,
	PRIMARY KEY(`product_id`)
);

ALTER TABLE `suppliers`
ADD FOREIGN KEY(`supplier_id`) REFERENCES `products`(`supplier_id`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
