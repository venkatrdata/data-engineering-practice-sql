select c.customer_name,
       sum(oi.quantity) as total_quantity
	   from customers as c 
	   inner join orders as o on c.customer_id = o.customer_id
	   inner join order_items as oi on o.order_id = oi.order_id
	   group by c.customer_id
	   order by total_quantity desc;

