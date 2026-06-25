create database E_commerce;
select * from campaigns;
select * from orders;
select * from products;
select * from returns;
select * from customers;


# E commerce operations

#Total Sales
select (round(sum(Net_Amount_INR)/1000000.0,0)) as total_sales_in_millions
from orders;

#Total Orders
select count(Order_ID) as total_orders from orders;

#Total Products
select count(Product_ID) as total_products from products;

#Total Discount Given
select round(sum(Discount_Amount_INR)/1000000.0,1) as total_discount from orders;

# Total sales by months
select Month, round(sum(Net_Amount_INR)/1000000.0,0) as Total_sales from orders
group by Month; 

# Top 10 products by Quantity
select Product_Name as products,sum(Quantity) as total_quantity from orders
group by Product_Name
order by sum(Quantity) desc
limit 10;

# Order status
select Order_Status, count(Order_ID) as orders
from orders
group by Order_Status;

# Refund Status
select Refund_Status, count(Return_ID) as total_returns
from returns
group by Refund_Status;

# Total Sales by Region
select state, round(sum(Final_Amount_INR)/1000000.0,0) as Total_sales From orders join customers
using(Customer_ID) 
group by state;



# Marketing

# Total Orders
select count(Order_ID) as Total_orders from orders;

# Total Customers
select count(Customer_ID) as total_customers from customers;

# Total Products
select count(Product_ID) as total_products from products;

# Total Campaigns
select count(Campaign_ID) as total_campaigns from campaigns;

# Monthly Orders
select month, count(Order_ID) as total_orders from orders
group by month;

# Orders by Category
select Category, count(Order_ID) as total_orders from orders
group by Category;

# Top 10 products by orders
select Product_Name, count(Order_ID) as orders from orders
group by Product_Name
order by count(Order_ID) desc
limit 10;

# Delivered vs Returned Orders
select Order_Status, count(Order_ID) as orders from orders
where Order_Status IN ('Delivered', 'Returned')
group by Order_Status;

# Customers by Region
select State, count(Customer_ID) as customers from customers
group by State;

# Returns by Product Category
select p.Category, count(r.Return_ID) as returns from products p join returns r using(Product_ID)
group by p.Category;
