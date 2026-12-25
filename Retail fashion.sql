create database Retail_fashion;
use Retail_fashion;
create table customer(customer_id varchar(20) primary key,age int,gender varchar(20),city varchar(50),email varchar(100));
create table product(product_id varchar(20) primary key,category varchar(50),color varchar(30),size varchar(20),season varchar(30),supplier varchar(100),cost_price decimal(10,2),list_price decimal(10,2));
create table store(store_id varchar(20) primary key,store_name varchar(100),region varchar(50),store_size_m2 int);
create table sales(transaction_id varchar(20) primary key,date date,product_id varchar(20),store_id varchar(20),customer_id varchar(20),quantity int,discount decimal(5,2),returned int,foreign key (product_id) references product(product_id),foreign key (store_id) references store(store_id),foreign key (customer_id) references customer(customer_id));
select *from customer;
select *from product;
select *from store;
select *from sales;

# CUSTOMER TABLE CLEANINING PROCESS
select * from customer where age is null or gender is null or city is null or email is null;
select * from customer where email not regexp '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$';
update customer set email = null where trim(email) = '';
select count(*) as missing_emails from customer where email is null;
update customer set email = 'not provided' where email is null;
update customer set gender="Unknown" where gender="???";
set sql_safe_updates=0;

# PRODUCT TABLE CLEANING PROCESS
select * from product where product_id is null or category is null or color is null or size is null or season is null or supplier is null or cost_price is null or list_price is null;
select * from product where trim(category) = '' or trim(color) = ''or trim(size) = ''or trim(season) = ''or trim(supplier) = '';
select sum(trim(category) = '') as missing_category,sum(trim(color) = '') as missing_color,sum(trim(size) = '') as missing_size,sum(trim(season) = '') as missing_season,sum(trim(supplier) = '') as missing_supplier from product;
update product set color = 'Unknown'where trim(color) = '';
update product set category = 'Unknown'where category = '???';

#STORE TABLE CLEANING PROCESS
select * from store where store_id is null or store_name is null or region is null or store_size_m2 is null;
select *from store where trim(store_name) = ''or trim(region) = '';
select * from store where store_name <> trim(store_name) or region <> trim(region);

#SALES TABLE CLEANING PROCESS
select * from sales where transaction_id is null or date is null or product_id is null or store_id is null or customer_id is null or quantity is null or discount is null or returned is null;
select * from sales where trim(transaction_id) = ''or trim(product_id) = ''or trim(store_id) = ''or trim(customer_id) = ''or trim(returned) = '';
select * from sales where transaction_id <> trim(transaction_id)or product_id <> trim(product_id)or store_id <> trim(store_id)or customer_id <> trim(customer_id);
  
#BUSINESS QUESTIONS
# What is the total revenue generated from all sales?
select sum(product.list_price*sales.quantity*(1-sales.discount))as total_revenue from sales inner join product on sales.product_id=product.product_id where sales.returned=0;
#INSIGHT - The business generated a total revenue of 10,137,231.97 from non-returned transactions.

#Which product category has the highest number of units sold?
select product.category,sum(sales.quantity) as quantity_sold from sales inner join product on sales.product_id=product.product_id where sales.returned=0 group by product.category order by quantity_sold desc;
#INSIGHT - Accessories recorded the highest sales quantity with 20,412 units, followed closely by Shoes with 20,347 units.
#INSIGHT - The Unknown category had the lowest quantity, with 996 units.

#Which store has generated the highest revenue?
select store.store_name,sum(product.list_price*sales.quantity*(1-sales.discount))as total_sales from sales inner join product on sales.product_id=product.product_id inner join store on store.store_id=sales.store_id where sales.returned=0 group by store.store_id,store.store_name order by total_sales desc limit 1;
#INSIGHT - Faro Outlet generated the highest revenue of 2,060,627.31, making it the top-performing store in terms of revenue.

#What is the average discount offered for each product category?
select product.category,round(avg(sales.discount)*100,2)as avg_discount from sales inner join product on sales.product_id=product.product_id group by product.category;
#INSIGHT - Shoes had the highest average discount of 5.96, while the Unknown category had the lowest average discount of 5.35.
#INSIGHT - This indicates that Shoes received slightly higher discounts compared to other categories.

#Which region generates the highest total sales revenue?
select store.region,sum(product.list_price*sales.quantity*(1-sales.discount))as total_sales from sales inner join product on sales.product_id=product.product_id inner join store on store.store_id=sales.store_id where sales.returned=0 group by store.region order by total_sales desc;
#INSIGHT - Algarve generated the highest revenue of 2,060,627.31, followed by Lisbon with 2,055,741.22. 
#INSIGHT - Porto recorded the lowest revenue of 1,996,526.16. This shows that Algarve was the top-performing region in terms of revenue.

#How many transactions were returned, and what is the overall return rate?
select count(*) as total_transactions,sum(case when returned = 1 then 1 else 0 end) as returned_transactions,round(sum(case when returned = 1 then 1 else 0 end) * 100.0/ count(*),2) as return_rate from sales;
#INSIGHT - Out of 45,312 total transactions, 4,492 transactions were returned, resulting in an overall return rate of 9.91%. 
#INSIGHT - This indicates that approximately 1 in 10 transactions resulted in a return.

#Which customers have made more than 5 transactions?
select customer.customer_id,count(sales.transaction_id)as orders from sales inner join customer on sales.customer_id=customer.customer_id group by customer.customer_id having orders>5;
#INSIGHT - Several customers made more than 5 transactions. Customer C006278 and C011508 recorded 9 transactions each, the highest among the listed customers.
#INSIGHT - This indicates the presence of repeat customers who contribute to regular sales.

#Rank stores based on total revenue using a window function.
select store_name,total_revenue,rank() over (order by total_revenue desc) as store_rank from (select store.store_name,sum(product.list_price * sales.quantity * (1 - sales.discount)) as total_revenue from sales inner join product  on sales.product_id = product.product_id inner join store on sales.store_id = store.store_id where sales.returned = 0 group by store.store_name,store.store_id) as store_revenue;
#INSIGHT - Faro Outlet secured the 1st rank with revenue of 2,060,627.31, followed by Lisbon Flagship in 2nd place.
#INSIGHT - Porto Center ranked 5th with the lowest revenue among the five stores. This ranking identifies Faro Outlet as the top revenue-generating store.

#Which stores have the highest number of returned transactions?
select store.store_name,count(sales.transaction_id) as returned_transactions from sales inner join store on store.store_id=sales.store_id  where sales.returned=1 group by store.store_name,store.store_id order by returned_transactions desc ;
#INSIGHT - Porto Center recorded the highest number of returned transactions, with 943 returns, followed by Online with 892 returns. 
#INSIGHT - Lisbon Flagship had the lowest number of returns, with 882.

#Which product categories generate revenue above the average category revenue?
select product.category,sum(product.list_price*sales.quantity*(1-sales.discount))as total_revenue from sales inner join product on sales.product_id=product.product_id where sales.returned=0 group by product.category having total_revenue > (select avg(category_revenue)from(select sum(product.list_price*sales.quantity*(1-sales.discount))as category_revenue from sales inner join product on sales.product_id=product.product_id where sales.returned=0 group by product.category)as total_revenue);
#INSIGHT - All five product categories generated revenue above the average category revenue.
#INSIGHT - Shoes recorded the highest revenue of 2,024,971.63, while Bottoms generated the lowest revenue of 1,975,061.83 among the five categories.
#INSIGHT - This indicates that revenue is distributed relatively evenly across the product categories.

#RECOMMENDATIONS
#1. Analyse customer preferences to identify popular products and improve product planning.
#2. Review pricing and discount strategies to increase profit margins.
#3. Investigate the reasons for high product returns and take steps to reduce them.
#4. Develop targeted marketing campaigns for low-performing regions.
#5. Introduce customer loyalty programmes to increase repeat purchases.
#6. Compare store performance regularly and improve sales strategies in underperforming stores.
#7. Maintain proper inventory levels based on product demand to avoid overstocking and stock shortages.
#8. Monitor monthly revenue trends to support better business planning.