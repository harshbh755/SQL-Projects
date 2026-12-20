TABLES 

CREATING TABLES 

CREATE TABLE users (userid INT PRIMARY KEY,signup_date VARCHAR(MAX) NOT NULL) INSERT INTO users (userid, signup_date) VALUES(1, '02-09-2014'),(2, '15-01-2015'),(3, '11-04-2014'),(4, '17-11-2015'),(10, '02-01-2016'),(9, '02-01-2016'),(7, '02-04-2013'),(8, '15-12-2013'),(5, '08-09-2015'),(6, '13-07-2014')

CREATE TABLE user_name (userid INT PRIMARY KEY,Names VARCHAR(MAX) NOT NULL,FOREIGN KEY (userid) REFERENCES users(userid)) INSERT INTO user_name (userid, Names) VALUES(1, 'Anshul'),(2, 'Rohan'),(3, 'Shreya'),(4, 'Priya'),(5, 'Aryan'),(6, 'Sara'),(7, 'Sahil'),(8, 'Tanvi'),(9, 'Ritika'),(10, 'Gaurav')

CREATE TABLE product (product_id INT PRIMARY KEY,product_name VARCHAR(100) NOT NULL,price INT NOT NULL) INSERT INTO product (product_id, product_name, price) VALUES(1, 'Dal Makani', 160),(2, 'Shahi Panner', 170),(3, 'Butter Chicken', 340),(4, 'Aloo Gobi', 150),(5, 'Chole Bhature', 100),(6, 'Fish Curry', 380),(7, 'Chicken Tikka', 300),(8, 'Mutton Biryani', 450),(9, 'Veg Pulao', 200),(10, 'Mango Lassi', 80),(11, 'Gulab Jamun', 100)

CREATE TABLE goldusers_signup (userid INT PRIMARY KEY,gold_signup_date VARCHAR(MAX) NOT NULL,FOREIGN KEY (userid) REFERENCES users(userid)) INSERT INTO goldusers_signup (userid, gold_signup_date) VALUES (1, '02-09-2014'),(2, '15-01-2015'),(3,'11-04-2014'),(4,'17-11-2015'),(10,'02-01-2016'),(9,'02-01-2016'),(7,'02-04-2013'),(8,'15-12-2013'),(5,'08-09-2015'),(6,'13-07-2014')

CREATE TABLE sales (order_id INT IDENTITY(1,1) PRIMARY KEY,userid INT NOT NULL,created_date VARCHAR(MAX) NOT NULL,product_id INT NOT NULL,FOREIGN KEY (userid) REFERENCES users(userid),FOREIGN KEY (product_id) REFERENCES product(product_id)) INSERT INTO sales (userid, created_date, product_id) VALUES(1, '19-04-2017', 2),(3, '18-12-2019', 1),(2, '20-07-2020', 3),(1, '23-10-2019', 2),(1, '19-03-2018', 3),(3, '20-12-2016', 2),(1, '09-11-2016', 1),(1, '20-05-2016', 3),(2, '24-09-2017', 1),(1, '11-03-2017', 2),(1, '11-03-2016', 1),(3, '10-11-2016', 1),(3, '07-12-2017', 2),(3, '15-12-2016', 2),(2, '08-11-2017', 2),(2, '10-09-2018', 3),(4, '01-05-2019', 1),(5, '23-11-2018', 3),(6, '30-06-2017', 9),(7, '12-08-2018', 8),(8, '19-03-2019', 7),(9, '04-12-2017', 6),(10, '22-09-2018', 2),(4, '17-08-2020', 1),(5, '12-05-2017', 10),(6, '27-01-2014', 11),(7, '02-04-2014', 7),(8, '15-12-2020', 8),(9, '08-09-2017', 8)

PROBLEMS

1
SELECT product.product_id, product.product_name, SUM(product.price) AS total_revenue FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY product.product_id, product.product_name ORDER BY total_revenue DESC

2
SELECT TOP 3 product.product_name, SUM(product.price) AS total_revenue FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY product.product_name ORDER BY total_revenue DESC

3
SELECT COUNT(DISTINCT userid) AS gold_user_count FROM goldusers_signup

4
SELECT SUM(product.price) AS gold_user_total_revenue FROM sales JOIN product ON sales.product_id = product.product_id JOIN goldusers_signup ON sales.userid = goldusers_signup.userid

5 
SELECT SUM(product.price) AS total_gold_revenue FROM sales JOIN product ON sales.product_id = product.product_id JOIN goldusers_signup ON sales.userid = goldusers_signup.userid

6
SELECT goldusers_signup.userid,user_name.Names,goldusers_signup.gold_signup_date, DATEDIFF(day,CONVERT(DATE, goldusers_signup.gold_signup_date,105), GETDATE()) AS tenure_in_days FROM goldusers_signup JOIN user_name ON goldusers_signup.userid = user_name.userid ORDER BY goldusers_signup.gold_signup_date ASC

7
SELECT TOP 1 product.product_name, COUNT(sales.product_id) AS order_frequency FROM sales JOIN product ON sales.product_id = product.product_id JOIN goldusers_signup ON sales.userid = goldusers_signup.userid GROUP BY product.product_name ORDER BY order_frequency DESC

8
SELECT YEAR(CONVERT(DATE, sales.created_date, 105)) AS sales_year,SUM(product.price) AS total_revenue FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY YEAR(CONVERT(DATE, sales.created_date, 105)) ORDER BY sales_year ASC

9
SELECT sales_year,total_revenue,total_revenue - LAG(total_revenue) OVER (ORDER BY sales_year) AS revenue_change FROM (SELECT RIGHT(sales.created_date, 4) AS sales_year,SUM(product.price) AS total_revenue FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY RIGHT(sales.created_date, 4)) t ORDER BY sales_year

10
SELECT (COUNT(DISTINCT goldusers_signup.userid) * 100.0 / COUNT(DISTINCT users.userid)) AS gold_signup_percentage FROM users LEFT JOIN goldusers_signup ON users.userid = goldusers_signup.userid

11
SELECT COUNT(sales.product_id) * 1.0 / COUNT(DISTINCT goldusers_signup.userid) AS avg_orders_per_gold_member FROM goldusers_signup LEFT JOIN sales ON goldusers_signup.userid = sales.userid

12
SELECT sales.userid,SUM(product.price) AS total_amount_spent FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY sales.userid ORDER BY total_amount_spent DESC

13
SELECT userid,COUNT(DISTINCT created_date) AS visit_frequency FROM sales GROUP BY userid ORDER BY visit_frequency DESC

14
WITH RankedOrders AS (SELECT sales.userid,user_name.Names, product.product_name,sales.created_date,ROW_NUMBER() OVER (PARTITION BY sales.userid ORDER BY sales.created_date ASC, sales.order_id ASC) AS rn FROM sales JOIN product ON sales.product_id = product.product_id JOIN user_name ON sales.userid = user_name.userid) SELECT userid,Names,product_name,created_date AS first_order_date FROM RankedOrders WHERE rn = 1 ORDER BY userid

15
SELECT product.product_id,product.product_name,COUNT(sales.product_id) AS total_purchased_count FROM sales JOIN product ON sales.product_id = product.product_id GROUP BY product.product_id, product.product_name ORDER BY total_purchased_count DESC

16
WITH CustomerItemCounts AS (SELECT sales.userid,user_name.Names,product.product_name,COUNT(sales.product_id) AS order_count,DENSE_RANK() OVER (PARTITION BY sales.userid ORDER BY COUNT(sales.product_id) DESC) AS rnk FROM sales JOIN product ON sales.product_id = product.product_id JOIN user_name ON sales.userid = user_name.userid GROUP BY sales.userid, user_name.Names, product.product_name) SELECT userid,Names,product_name,order_count FROM CustomerItemCounts WHERE rnk = 1 ORDER BY userid

17
WITH PostGoldOrders AS (SELECT sales.userid,user_name.Names,product.product_name,sales.created_date,ROW_NUMBER() OVER (PARTITION BY sales.userid ORDER BY CONVERT(DATE, sales.created_date, 105) ASC, sales.order_id ASC) AS rn FROM sales JOIN goldusers_signup ON sales.userid = goldusers_signup.userid JOIN product ON sales.product_id = product.product_id JOIN user_name ON sales.userid = user_name.userid WHERE CONVERT(DATE, sales.created_date, 105) >= CONVERT(DATE, goldusers_signup.gold_signup_date, 105)) SELECT userid,Names,product_name,created_date AS first_order_as_gold FROM PostGoldOrders WHERE rn = 1 ORDER BY userid

18
WITH PreGoldOrders AS (SELECT sales.userid,user_name.Names,product.product_name,sales.created_date,ROW_NUMBER() OVER (PARTITION BY sales.userid ORDER BY sales.created_date DESC, sales.order_id DESC) AS rn FROM sales JOIN goldusers_signup ON sales.userid = goldusers_signup.userid JOIN product ON sales.product_id = product.product_id JOIN user_name ON sales.userid = user_name.userid WHERE sales.created_date < goldusers_signup.gold_signup_date) SELECT userid,Names,product_name,created_date AS last_purchase_before_gold FROM PreGoldOrders WHERE rn = 1 ORDER BY userid

19
SELECT sales.userid,COUNT(sales.product_id) AS pre_gold_order_count,SUM(product.price) AS pre_gold_total_spend FROM sales JOIN goldusers_signup ON sales.userid = goldusers_signup.userid JOIN product ON sales.product_id = product.product_id WHERE sales.created_date < goldusers_signup.gold_signup_date GROUP BY sales.userid

20
SELECT sales.userid, user_name.Names,sales.created_date, product.product_name, product.price,CASE WHEN goldusers_signup.gold_signup_date IS NOT NULL AND sales.created_date >= goldusers_signup.gold_signup_date THEN CAST(DENSE_RANK() OVER (PARTITION BY sales.userid, (CASE WHEN sales.created_date >= goldusers_signup.gold_signup_date THEN 1 ELSE 0 END) ORDER BY sales.created_date DESC) AS VARCHAR)ELSE 'na'END AS gold_transaction_rank FROM sales JOIN product ON sales.product_id = product.product_id JOIN user_name ON sales.userid = user_name.userid LEFT JOIN goldusers_signup ON sales.userid = goldusers_signup.userid ORDER BY sales.userid, sales.created_date DESC



SELECT sales.userid,COUNT(sales.product_id) AS post_gold_order_count,SUM(product.price) AS post_gold_total_spend FROM sales JOIN goldusers_signup ON sales.userid = goldusers_signup.userid JOIN product ON sales.product_id = product.product_id WHERE sales.created_date > goldusers_signup.gold_signup_date GROUP BY sales.userid



