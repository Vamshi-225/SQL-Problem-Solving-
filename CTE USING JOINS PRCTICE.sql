-- CTE: CTE Means Common Table Expression, it Stores The Data As Temporary Named Result Set defined by using With Clause Works Only With in The Existed Query is Known As CTE.
create Database CTE_Solutions;
use CTE_Solutions;

CREATE TABLE Customers
(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    registration_date DATE
);
INSERT INTO Customers VALUES
(1, 'Rahul', 'Hyderabad', 'rahul@gmail.com', '2025-01-10'),
(2, 'Priya', 'Bangalore', 'priya@gmail.com', '2025-02-15'),
(3, 'Kiran', 'Hyderabad', 'kiran@gmail.com', '2025-03-20'),
(4, 'Sneha', 'Chennai', 'sneha@gmail.com', '2025-04-12'),
(5, 'Arjun', 'Mumbai', 'arjun@gmail.com', '2025-05-05'),
(6, 'Divya', 'Bangalore', 'divya@gmail.com', '2025-06-18'),
(7, 'Vijay', 'Hyderabad', 'vijay@gmail.com', '2025-07-22'),
(8, 'Ananya', 'Chennai', 'ananya@gmail.com', '2025-08-10');

CREATE TABLE Categories
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);
INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Furniture'),
(4, 'Accessories');

CREATE TABLE Products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);
INSERT INTO Products VALUES
(101, 'Laptop', 1, 55000),
(102, 'Mobile', 1, 25000),
(103, 'Headphones', 1, 2000),
(104, 'T-Shirt', 2, 800),
(105, 'Jeans', 2, 1500),
(106, 'Office Chair', 3, 7000),
(107, 'Table', 3, 5000),
(108, 'Smart Watch', 4, 4000);

CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

INSERT INTO Orders VALUES
(1001, 1, '2025-09-01', 'Delivered'),
(1002, 2, '2025-09-03', 'Delivered'),
(1003, 3, '2025-09-05', 'Cancelled'),
(1004, 1, '2025-09-10', 'Delivered'),
(1005, 4, '2025-09-12', 'Pending'),
(1006, 5, '2025-09-15', 'Delivered'),
(1007, 6, '2025-09-18', 'Delivered'),
(1008, 7, '2025-09-20', 'Cancelled'),
(1009, 8, '2025-09-22', 'Delivered'),
(1010, 2, '2025-09-25', 'Delivered');

CREATE TABLE Order_Items
(
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

INSERT INTO Order_Items VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 103, 2, 2000),
(3, 1002, 102, 1, 25000),
(4, 1003, 104, 2, 800),
(5, 1004, 108, 1, 4000),
(6, 1004, 103, 1, 2000),
(7, 1005, 106, 1, 7000),
(8, 1006, 105, 2, 1500),
(9, 1007, 107, 1, 5000),
(10, 1008, 101, 1, 55000),
(11, 1009, 104, 3, 800),
(12, 1010, 108, 2, 4000);

CREATE TABLE Payments
(
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);

INSERT INTO Payments VALUES
(1, 1001, '2025-09-01', 'UPI', 'Successful', 59000),
(2, 1002, '2025-09-03', 'Card', 'Successful', 25000),
(3, 1003, '2025-09-05', 'UPI', 'Failed', 1600),
(4, 1004, '2025-09-10', 'Cash', 'Successful', 6000),
(5, 1005, '2025-09-12', 'Card', 'Pending', 7000),
(6, 1006, '2025-09-15', 'UPI', 'Successful', 3000),
(7, 1007, '2025-09-18', 'Card', 'Successful', 5000),
(8, 1008, '2025-09-20', 'UPI', 'Failed', 55000),
(9, 1009, '2025-09-22', 'Cash', 'Successful', 2400),
(10, 1010, '2025-09-25', 'UPI', 'Successful', 8000);

show tables;

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;

-- Create a CTE to display all customers who belong to Hyderabad.
with Hyd_Cust as (
select Customer_Name,city
from Customers
where city='hyderabad'
)
select * from Hyd_Cust;

-- Create a CTE to find products whose price is greater than ₹5,000.
with PriceG5000 as (
select Product_id,Product_Name,Price
from Products
Where Price > 5000
)
select Product_Name,Price
from PriceG5000;

-- Create a CTE to display only Delivered orders.
with Delivered_orders_CTE as(
select customer_id,order_status
from orders
where order_status = 'Delivered'
)
select customer_id,order_status
from Delivered_orders_CTE;

-- Create a CTE to calculate the total order amount for each order.
with  total_order_amountcte as (
select product_id,(quantity * unit_Price) as Total_Price
from order_items
)
select * from total_order_amountcte;

-- 5. Create a CTE to find customers who registered after March 2025.
with registered_after_March_2025 as(
select 
customer_name,
date_format(registration_date,'%Y') as Year,
date_format(registration_date,'%M') as Month
from customers
where registration_date>'2025-03-01'
)
select * from registered_after_March_2025;

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
-- Find the total amount spent by each customer.
With Total_amount_by_customer as(
select c.customer_name,sum(oi.quantity*oi.unit_price) as Revenue
from orders as o
join customers as c
on o.customer_id=c.customer_id
join order_items as oi
on o.order_id = oi.order_id
group by c.customer_name
)
select * from Total_amount_by_customer;


SELECT * FROM Order_Items;
SELECT * FROM Products;
-- Find the top 3 most expensive products.
With top3_expensive_products as
(
select product_id,product_name,price
from products
)
select * from top3_expensive_products
order by price desc
limit 3;


SELECT * FROM customers;
SELECT * FROM orders;
select * from Order_items;
-- Find the total revenue generated by each product category.
with revenue_gen_by_cat as
(
select c.category_Name,sum(oi.quantity*oi.unit_price)as Revenue_Generated
from Categories as c
join products as p
on c.category_id=p.category_id
join order_items as oi
on p.product_id = oi.product_id
group by c.category_Name
)
select * from revenue_gen_by_cat
order by Revenue_Generated desc;

-- Find customers who placed more than one order.
with More_Than_one_order as
(
select c.customer_name,count(o.order_id) as order_count
from customers as c
join orders as o
on c.customer_id = o.customer_id
group by c.customer_name
having order_count>1
)
select * from More_Than_one_order
order by order_count desc;

-- Find the city generating the highest sales revenue.
with city_wise_Revenue as 
(
select c.city,sum(oi.quantity*oi.unit_price) as city_Revenue
from customers as c
join orders as o
on c.customer_id = o.customer_id
join order_items as oi
on o.order_id=oi.order_id
group by  c.city
)
select * from city_wise_Revenue;

SELECT * FROM customers;
SELECT * FROM orders;
select * from Order_items;
-- month Wise Sales

with Month_Wise_SalesCTE as (
select 
date_format(o.order_date,'%M') as Month,sum(oi.quantity*oi.unit_Price) as revenue
from orders as o
join order_items as oi
on o.order_id = oi.order_id
group by Month
)
select * from Month_Wise_SalesCTE;

-- Find the second-highest spending customer.
select * from Customers;
select * from orders;
select * from order_items;

with Second_Highest_Spending_CTE as 
(
select c.customer_name,sum(oi.quantity*oi.unit_price) as Spending
from customers as c 
join orders as o
on c.customer_id = o.customer_id
join order_items as oi
on oi.order_id = o.order_id
group by c.customer_name
),
customer_rank as 
(
select customer_name,Spending,
dense_Rank() over(order by Spending desc) as Spending_Rank
from Second_Highest_Spending_CTE
)
select * from customer_rank
where Spending_Rank=2;

-- Find the percentage contribution of each product category to total revenue.
select * from categories;
select * from Products;
select * from order_items;

with category_revenue as 
(
select c.category_name,sum(oi.quantity*oi.unit_price) as category_revenue
from order_items as oi
join products as p
on oi.product_id = p.product_id
join categories as c
on c.category_id = p.category_id
group by c.category_name
),
Total_Revenue as 
(
select sum(category_revenue) as OverAll_Revenue
from category_revenue
)
select cr.category_name,cr.category_revenue,tr.OverAll_Revenue,(cr.category_revenue/tr.OverAll_Revenue)*100 as Contribution_Percentage
from category_revenue as cr
cross join Total_Revenue as tr
order by Contribution_Percentage desc;

-- Find customers who have never placed an order.
select * from customers;
select * from orders;
with person_never_placed_an_order as 
(
select c.customer_name,o.order_id
from customers as c
left join orders as o
on c.customer_id = o.customer_id
)
select * from person_never_placed_an_order
where order_id is null;

-- Find the monthly revenue and month-over-month growth.

-- Find the top-selling product in each category.

WITH Top_Selling_Product AS
(
    SELECT
        c.category_name,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS Revenue
    FROM categories AS c
    JOIN products AS p
        ON c.category_id = p.category_id
    JOIN order_items AS oi
        ON p.product_id = oi.product_id
    GROUP BY c.category_name, p.product_name
),
Product_Rank AS
(
    SELECT
        category_name,
        product_name,
        Revenue,
        DENSE_RANK() OVER (
            PARTITION BY category_name
            ORDER BY Revenue DESC
        ) AS Product_Rank
    FROM Top_Selling_Product
)
SELECT *
FROM Product_Rank
WHERE Product_Rank = 1;


