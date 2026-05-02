-- D1:
DROP DATABASE IF EXISTS `Store_db`;
CREATE DATABASE `Store_db`;
USE `Store_db`;

CREATE TABLE `Categories`(
	`Category_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Category_Name` VARCHAR(100) NOT NULL
);

CREATE TABLE `Users`(
	`User_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Full_Name` VARCHAR(100) NOT NULL,
    `Email` VARCHAR(100) UNIQUE,
    `Address` TEXT
);

CREATE TABLE `Products`(
	`Product_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Product_Name` VARCHAR(200) NOT NULL,
    `Price` DECIMAL(18, 4),
    `Stock_Quantity` INT CHECK (`Stock_Quantity` >= 0),
    `Category_Id` INT NOT NULL,
    CONSTRAINT `fk_Category_Product`
    FOREIGN KEY (`Category_Id`) REFERENCES `Categories`(`Category_Id`)
    ON DELETE CASCADE
);

CREATE TABLE `Orders` (
	`Order_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `User_Id` INT NOT NULL,
    `Order_Date` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `Status` ENUM ('Pending', 'Paid', 'Cancelled'),
    `Delivery_Address` TEXT,
    `Total_Money` DECIMAL(18, 4) NOT NULL CHECK (`Total_Money` > 0),
    CONSTRAINT `fk_User_Order`
    FOREIGN KEY(`User_Id`) REFERENCES `Users`(`User_Id`)
    ON DELETE CASCADE
);

CREATE TABLE `Order_Details`(
	`Detail_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Order_Id` INT NOT NULL,
    `Product_Id` INT NOT NULL,
    `Quantity` INT CHECK(`Quantity` > 0),
    `Price_At_Purchase` DECIMAL(18, 4) NOT NULL CHECK (`Price_At_Purchase` > 0),
    CONSTRAINT `fk_Order_OD`
    FOREIGN KEY (`Order_Id`) REFERENCES `Orders`(`Order_Id`)
    ON DELETE CASCADE,
    CONSTRAINT `fk_Product_OD`
    FOREIGN KEY (`Product_Id`) REFERENCES `Products` (`Product_Id`)
    ON DELETE CASCADE
);

-- MỞ RỘNG LẤY BẢNG ORDER_LOG
CREATE TABLE `Order_Logs`(
	`Log_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Order_Id` INT NOT NULL,
    `Old_Status` ENUM('Pending', 'Paid', 'Cancelled'),
    `New_Status` ENUM('Pending', 'Paid', 'Cancelled'),
    `Changed_By` ENUM('Admin', 'User') NOT NULL,
    `Changed_At` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_Order_Log`
    FOREIGN KEY (`Order_Id`) REFERENCES `Orders`(`Order_Id`)
    ON DELETE CASCADE
);

INSERT INTO `Categories`
VALUES
	(1,'Electronics'),
	(2, 'Clothing'),
	(3, 'Books'),
	(4, 'Home Appliances'),
	(5, 'Toys'),
	(6, 'Sports'),
	(7, 'Beauty'),
	(8, 'Automotive'),
	(9, 'Food'),
	(10, 'Stationery');
    
    
INSERT INTO `Users`
VALUES
	(1, 'Nguyen Van A', 'a@gmail.com', 'Ha Noi'),
	(2, 'Tran Thi B', 'b@gmail.com', 'Hai Phong'),
	(3, 'Le Van C', 'c@gmail.com', 'Da Nang'),
	(4, 'Pham Thi D', 'd@gmail.com', 'HCM'),
	(5, 'Hoang Van E', 'e@gmail.com', 'Can Tho'),
	(6, 'Vu Thi F', 'f@gmail.com', 'Hue'),
	(7, 'Dang Van G', 'g@gmail.com', 'Nha Trang'),
	(8, 'Bui Thi H', 'h@gmail.com', 'Quang Ninh'),
	(9, 'Do Van I', 'i@gmail.com', 'Bac Ninh'),
	(10, 'Nguyen Thi K', 'k@gmail.com', 'Thanh Hoa');
    
INSERT INTO `Products`
VALUES
	(1, 'iPhone 15', 20000000, 10, 1),
	(2, 'T-Shirt', 200000, 50, 2),
	(3, 'Harry Potter Book', 150000, 30, 3),
	(4, 'Microwave', 2500000, 5, 4),
	(5, 'Lego Set', 800000, 0, 5),
	(6, 'Football', 300000, 20, 6),
	(7, 'Lipstick', 250000, 40, 7),
	(8, 'Car Oil', 500000, 15, 8),
	(9, 'Chocolate', 100000, 100, 9),
	(10, 'Notebook', 20000, 200, 10);
    
INSERT INTO `Orders` 
VALUES
	(1, 1, '2024-01-05 10:15:00', 'Paid', 'Ha Noi', 20000000),
	(2, 2, '2024-01-10 14:30:00', 'Pending', 'Hai Phong', 400000),
	(3, 3, '2024-02-02 09:00:00', 'Cancelled', 'Da Nang', 150000),
	(4, 4, '2024-02-18 16:45:00', 'Paid', 'HCM', 2500000),
	(5, 5, '2024-03-01 11:20:00', 'Paid', 'Can Tho', 800000),
	(6, 6, '2024-03-12 08:10:00', 'Pending', 'Hue', 300000),
	(7, 7, '2024-03-25 19:00:00', 'Paid', 'Nha Trang', 250000),
	(8, 8, '2024-04-03 13:55:00', 'Cancelled', 'Quang Ninh', 500000),
	(9, 9, '2024-04-15 07:40:00', 'Paid', 'Bac Ninh', 100000),
	(10, 10, '2024-04-28 21:10:00', 'Pending', 'Thanh Hoa', 20000);
    
INSERT INTO `Order_Details`
VALUES
	(1, 1, 1, 1, 20000000),
	(2, 2, 2, 2, 200000),
	(3, 3, 3, 1, 150000),
	(4, 4, 4, 1, 2500000),
	(5, 5, 5, 1, 800000),
	(6, 6, 6, 1, 300000),
	(7, 7, 7, 1, 250000),
	(8, 8, 8, 1, 500000),
	(9, 9, 9, 1, 100000),
	(10, 10, 10, 1, 20000);
    
    
INSERT INTO `Order_Logs`
VALUES
	(1, 1, 'Pending', 'Paid', 'User', '2024-01-05 11:00:00'),
	(2, 2, 'Pending', 'Cancelled', 'User', '2024-01-10 15:00:00'),
	(3, 3, 'Pending', 'Cancelled', 'Admin', '2024-02-02 10:00:00'),
	(4, 4, 'Pending', 'Paid', 'User', '2024-02-18 17:00:00'),
	(5, 5, 'Pending', 'Paid', 'Admin', '2024-03-01 12:00:00'),
	(6, 6, 'Pending', 'Paid', 'User', '2024-03-12 09:00:00'),
	(7, 7, 'Pending', 'Paid', 'User', '2024-03-25 20:00:00'),
	(8, 8, 'Pending', 'Cancelled', 'Admin', '2024-04-03 14:30:00'),
	(9, 9, 'Pending', 'Paid', 'User', '2024-04-15 08:30:00'),
	(10, 10, 'Pending', 'Cancelled', 'User', '2024-04-28 22:00:00');


-- Q1:
SELECT O.`Order_Id`, O.`Order_Date`, U.`Full_Name`, O.`Total_Money`
FROM `orders` O
INNER JOIN `users` U ON U. `User_Id` = O. `User_Id`;

-- Q2 Tìm tất cả sản phẩm thuộc category = 'Electronics'

SELECT * 
FROM `products`
WHERE `Category_Id` = 1;
-- Q3: Tìm danh sách users (user_id, full_name, email)

SELECT `User_Id`, `Full_Name`, `Email`
FROM `users`;

-- Q4: Tính tổng số tiền tất cả đơn hàng trong hệ thống.
SELECT SUM(`Total_Money`) AS `Tổng Danh Thu`
FROM `orders`;

-- Q5: Tính tổng số lượng sản phẩm đã bán theo từng product:
SELECT P.`Product_Id`, P.`Product_Name`, SUM(OD. `Quantity`) AS `Total_Quantity`
FROM `order_details` OD
INNER JOIN `products` P ON P. `Product_Id`= OD. `Product_Id`
GROUP BY P.`Product_Id`, P.`Product_Name`;


-- Tìm sản phẩm có tổng số lượng bán lớn nhất.
SELECT P.`Product_Id`, P.`Product_Name`, SUM(OD. `Quantity`) AS `Total_Quantity`
FROM `order_details` OD
INNER JOIN `products` P ON P. `Product_Id`= OD. `Product_Id`
GROUP BY P.`Product_Id`, P.`Product_Name`
HAVING SUM(OD. `Quantity`) = (SELECT MAX(T5. `Total`) 
							  FROM (SELECT P1.`Product_Id`, P1.`Product_Name`, SUM(OD1. `Quantity`) AS `Total`
							  FROM `order_details` OD1
							  INNER JOIN `products` P1 ON P1. `Product_Id`= OD1. `Product_Id`
							  GROUP BY P1.`Product_Id`, P1.`Product_Name`) AS T5 );
                              
-- Q7: Lấy danh sách đơn hàng kèm:
-- order_id
-- full_name
-- total_money
-- số lượng sản phẩm trong đơn
SELECT OD.`Order_Id`, U.`Full_Name`, OD. `Price_At_Purchase` AS `total_money`, OD. `Quantity`
FROM `order_details` OD 
INNER JOIN `orders` O ON O. `Order_Id` = OD. `Order_Id`
INNER JOIN `users` U ON U .`User_Id` = O. `User_Id`;

-- Q8: Tìm sản phẩm không xuất hiện trong bất kỳ Order_Details nào 
SELECT P. `Product_Id`, P.`Product_Name`
FROM `products` P
WHERE `Product_Id` NOT IN (SELECT DISTINCT `Product_Id` FROM `order_details`);

-- Q9: Tìm danh sách users đã từng mua hàng, kèm số đơn hàng của mỗi user.
SELECT U. `User_Id`, U. `Full_Name`, COUNT(O.`User_Id`) AS `Total_Order`
FROM `orders` O
INNER JOIN `users` U ON U. `User_Id` = O .`User_Id`
GROUP BY U. `User_Id`, U. `Full_Name`;
-- Tìm sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm.

SELECT `Product_Id`, `Product_Name`, `Price`
FROM `products`
WHERE `Price` > (SELECT AVG(`Price`) FROM `products`);

-- Q11: Tìm users có tổng chi tiêu lớn hơn mức trung bình của tất cả users.
SELECT U. `User_Id`, U. `Full_Name`, SUM(OD. `Quantity` * OD. `Price_At_Purchase`) AS `Total_Spent`
FROM `users` U
INNER JOIN `orders` O ON O .`User_Id` = U .`User_Id`
INNER JOIN `order_details` OD ON  OD. `Order_Id` = O. `Order_Id`
WHERE  O.`Status` = 'Paid'
GROUP BY U. `User_Id`, U. `Full_Name`
HAVING SUM(O. `Total_Money`) > (SELECT AVG(temp. `User_Total`)
								FROM (SELECT SUM(OD1. `Quantity` * OD1. `Price_At_Purchase`) AS `User_Total`
									  FROM `orders` O1
                                      INNER JOIN `order_details` OD1 ON OD1 .`Order_Id` = O1. `Order_Id`
                                      WHERE O1. `Status` = 'Paid'
                                      GROUP BY O1. `User_Id`) AS `temp`);
 -- Q12: Tìm đơn hàng có giá trị lớn nhất trong hệ thống.
 SELECT *
 FROM `orders`
 WHERE `Total_Money` = (SELECT MAX(`Total_Money`) FROM `orders`);
 
 -- Q13: Tìm category có tổng doanh thu cao nhất.
 SELECT C. `Category_Id`, C.`Category_Name`, SUM(OD. `Quantity` * OD.`Price_At_Purchase`) AS `Doanh thu`
 FROM `categories` C
INNER JOIN `products` P ON P. `Category_Id` = C. `Category_Id`
INNER JOIN `order_details` OD ON OD. `Product_Id` = P.`Product_Id`
INNER JOIN `orders` O ON O.`Order_Id` = OD. `Order_Id`
WHERE O. `Status` = 'Paid'
GROUP BY C. `Category_Id`, C.`Category_Name`
HAVING SUM(OD. `Quantity` * OD.`Price_At_Purchase`) = (SELECT MAX(temp.`Category_Revenue`) 
													   FROM (SELECT SUM(OD1. `Quantity` * OD1.`Price_At_Purchase`) AS `Category_Revenue`
															 FROM `products` P1
                                                             INNER JOIN `order_details` OD1 ON OD1. `Product_Id` = P1. `Product_Id`
                                                             INNER JOIN `orders` O1 ON O1. `Order_Id` = OD1. `Order_Id`
                                                             WHERE O1. `Status` = 'Paid'
                                                             GROUP BY P1. `Category_Id`) AS `temp`);
-- Q14: Tìm top 3 sản phẩm bán chạy nhất (theo quantity).
-- Theo quantity giảm dần
-- Nếu bằng nhau thì ưu tiên product_id nhỏ hơn

SELECT P. `Product_Id`, P. `Product_Name`, SUM(OD.`Quantity`) AS `Total`
FROM `order_details` OD
INNER JOIN `products` P ON P. `Product_Id` = OD. `Product_Id`
INNER JOIN `orders` O ON O. `Order_Id` = OD. `Order_Id`
WHERE O.`Status` = 'Paid'
GROUP BY P. `Product_Id`, P. `Product_Name`
ORDER BY `Total` DESC, P.`Product_Id`
LIMIT 3;

 -- Q15: Tìm users chưa từng đặt bất kỳ đơn hàng nào.
 SELECT `User_Id`, `Full_Name`
 FROM `users`
 WHERE `User_Id`NOT IN (SELECT DISTINCT `User_Id` FROM `orders`);
