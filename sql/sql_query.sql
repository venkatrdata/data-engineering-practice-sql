SELECT customers.customer_id,
       customers.customer_name,
       customers.city,
       customers.signup_date
    from customers
    where signup_date >= '2025-01-01'
    and signup_date < '2026-01-01'
    order by signup_date desc;
