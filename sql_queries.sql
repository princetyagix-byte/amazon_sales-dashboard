use amazon;
select*from amazon_sales;
select*from amazon_sales where total_revenue>"300" and quantity_sold<"5";
select*from amazon_sales where total_revenue between '200' and '500' and total_revenue !='300';
select * from amazon_sales where total_revenue>'1000' and customer_region in ('asia','europe');
select *from amazon_sales where product_category like "A%" and total_revenue>2000;
select * from amazon_sales where product_category like"%shi%" or '%ook%';
select*from amazon_sales where product_category like'%n' and customer_region='asia';
select*from amazon_sales where product_category like'h%' and customer_region!="asia";
select * from amazon_sales where total_revenue>1000 and quantity_sold>3 or customer_region="asia";
select*from amazon_sales where total_revenue>1000 and customer_region="asia" or customer_region="europe" and total_revenue>1000;
select*from amazon_sales where total_revenue between 1000 and 2000  and quantity_sold=4 or quantity_sold=3;
select*from amazon_sales where length(product_category)=5;
select*from amazon_sales where total_revenue>2000 order by total_revenue desc;
select*from amazon_sales where quantity_sold<3 order by customer_region asc, total_revenue desc;
select*from amazon_sales where customer_region="asia" order by total_revenue desc limit 5;
select*from amazon_sales where customer_region="asia" order by total_revenue asc limit 5;
select*from amazon_sales where customer_region like "B%" order by total_revenue desc;
select*from amazon_sales where total_revenue>0 or total_revenue<0;
select*from amazon_sales where total_revenue=1 and total_revenue>10;
select*from amazon_sales where product_category like "f%" and total_revenue>2000 and quantity_sold>4;
select * from amazon_sales where customer_region!="asia" and quantity_sold>3 order by customer_region asc limit 3;
select * from amazon_sales  where total_revenue>200 and total_revenue<100;

select customer_region , sum(total_revenue),avg(total_revenue),max(total_revenue),min(total_revenue) 
from amazon_sales group by customer_region having sum(total_revenue)>'500000' order by sum(total_revenue) desc limit 3;
select product_category,sum(quantity_sold) from amazon_sales group by(product_category) having sum(quantity_sold)>25000;


select product_category,sum(total_revenue) from amazon_sales group by product_category order by sum(total_revenue) desc limit 10;
select * from amazon_sales where product_category regexp'^[AEIOU]';
select customer_region , sum(total_revenue) as total_sale from amazon_sales group by customer_region having sum(total_revenue)>avg(total_revenue) order by customer_region desc;
select*from amazon_sales where product_category not like 'f%' and product_category not like '%n';
select * from amazon_sales order by total_revenue desc limit 20 offset 41;
select customer_region, count(product_id) from amazon_sales group by customer_region having count(product_id)>'12515';

select*from amazon_sales;
select distinct(customer_region) from amazon_sales;
select product_category from amazon_sales;
select *from amazon_sales where quantity_sold<"3";
select * from amazon_sales where total_revenue="200";
select * from amazon_sales where customer_region !="Europe";
select*from amazon_sales where total_revenue>="200";
select*from amazon_sales where total_revenue!="200";
select*from amazon_sales where total_revenue between 200 and 300;
select*from amazon_sales where total_revenue>200 and customer_region="asia";
select*from amazon_sales where customer_region="asia" or customer_region="europe";
select*from amazon_sales where total_revenue>200 and quantity_sold>5;
select*from amazon_sales where customer_region!="asia";
select*from amazon_sales where total_revenue>300 and quantity_sold>5;
select *from amazon_sales where product_category like "F%";

select payment_method,rating ,review_count , case
when rating='5' then 'excellent_review'
when rating>'4' then 'good_review'
when rating>'3' then 'average_review'
else 'bad'  end as review_section from amazon_sales;

select*from amazon_sales;
select customer_region,sum(total_revenue),count(order_id) from amazon_sales
 group by customer_region having sum(total_revenue)>'8200000' and count(order_id)>'50';
 
select product_category,avg(price),count(product_id) from amazon_sales 
group by product_category having avg(price)>'252' and count(product_id)>'20';

select product_category,sum(total_revenue),count(product_id) from amazon_sales 
group by product_category having sum(price)>'545000' and count(product_id)>'10';

select customer_region,max(total_revenue),min(total_revenue) from amazon_sales
 group by customer_region having max(total_revenue)>'500'and min(total_revenue)<'7';



select product_category ,sum(total_revenue) from amazon_sales
 group by product_category having sum(total_revenue) between '5400000' and '5480000';

select product_category,sum(total_revenue) from amazon_sales where product_category regexp'^[BS]' 
group by product_category having sum(total_revenue)>'5400000';

select customer_region,sum(total_revenue) from amazon_sales where customer_region not in ('asia','europe','middle east')
 group by customer_region having sum(total_revenue)>'5400000';
 
 select year(order_date),min(order_date) as first_order from amazon_sales group by year(order_date) ;
  select year(order_date),max(order_date) as first_order from amazon_sales group by year(order_date) ;
  select customer_region,min(order_date) as earliest_order from amazon_sales group by customer_region;
  
  select customer_region ,max(order_date) from amazon_sales where year(order_date)=2022 group by max(order_date);
  select customer_region from amazon_sales group by customer_region order by order_date desc;
  select customer_region,max(order_date) from amazon_sales where year(order_date)='2022' group by customer_region;
  select * from amazon_sales where order_date between '5' and '6' order by order_date asc;
  
  select customer_region,sum(total_revenue),count(order_id),max(order_date) from amazon_sales where year(order_date)='2023' 
  group by customer_region ;
  
select product_category,sum(total_revenue),avg(price),count(order_id) from amazon_sales group by product_category
 having sum(total_revenue)>'500000' and avg(price)>'252'and count(order_id)>'20';
 
 select order_id,sum(quantity_sold),avg(quantity_sold),max(order_date) from amazon_sales where year(order_date)='2023'
 group by order_id;
 
 select customer_region ,sum(total_revenue),avg(total_revenue),count(order_id),avg(order_id) from amazon_sales 
 group by customer_region having sum(total_revenue)>avg(total_revenue) and count(order_id)<avg(order_id);
 
 
select*from amazon_sales;
select*from amazon_sales where order_date>'2023-01-01';
select*from amazon_sales where order_date<'2024-01-01';
select product_category from amazon_sales where order_date='2022-09-28';
select * from amazon_sales where order_date between'2023-01-01' and '2023-12-31';

select year(order_date) from amazon_sales group by year(order_date);
select month(order_date) from amazon_sales group by month(order_date);
select day(order_date) from amazon_sales group by day(order_date);
select order_id from amazon_sales where month(order_date)='1';

select order_id from amazon_sales where year(order_date)='2023' and '2024';
select order_id from amazon_sales where month(order_date)='4';
select * from amazon_sales where year(order_date)='2023' and month(order_date)='12';
select * from amazon_sales where quarter(order_date)='1';

select year(order_date),sum(total_revenue) from amazon_sales group by year(order_date);
select month(order_date),sum(total_revenue) as total_number_order from amazon_sales group by month(order_date);
select day(order_date),avg(total_revenue) from amazon_sales group by day(order_date);

alter table products change ï»¿OrderID OrderID varchar(50);
ALTER TABLE products modify productID varchar(50);
ALTER TABLE products add constraint primary key (productID);

alter table orders add constraint fk_customer foreign key(customerID)references customers(customerID);
alter table orders add constraint fk_products foreign key(productID)references products(productID);

# show orders with cutomer details and product details

select o.orderID,c.customerName,p.ProductName from orders o join customers c on c.customerID=o.customerID 
join products p on p.productID=o.productid;

select o.customerName,o.price,o.orderID from orders o;
SELECT o.customerName ,o.price from orders o where o.price >'100' ;

select o.orderID,c.customerName,o.orderDate from orders o join customers c on c.customerID=O.customerID;

select c.customerID, o.orderID from customers c join orders o on c.customerID=o.customerID where c.customerID= o.orderID;

select o.orderid,c.customername from orders o join customers c on c.customerid=o.customerid;
select o.orderid ,p.productname from orders o join products p on o.productid=p.productid;
select c.customername,p.productname,o.price from orders o join products p on  p.productid=o.productid join
 customers c on  c.customerid=o.customerid;
 select c.customername , o.productname from orders o join customers c on c.customerid=o.customerid;
 
 select*from orders where orderdate>'2026-08-05';
 select o.orderid,o.customername,o.quantity from orders o where quantity>'2';
 select o.customername,o.productcategory from orders o where productcategory = 'snacks';