USE pizza_db;

select * from customers;
select * from address;
select * from ingredient;
select * from inventory;
select * from item;
select * from orders;
select * from recipe;
select * from rota;
select * from shift;
select * from staff;


#total orders
select * from orders;

SELECT 

    o.order_id,
    i.item_price,
    i.item_id,
    i.item_cat,
    i.item_name,
    o.created_at,
    a.delivery_address1,
    a.delivery_address2,
    a.delivery_city,
    a.delivery_zipcode,
    o.delivery
FROM
    orders o
        LEFT JOIN
    item i ON o.item_id = i.item_id
        LEFT JOIN
    address a ON o.add_id = a.add_id;

 SELECT 
 s.item_name,
 s.ing_id,
 s.ing_name,
 s.order_quantity,
 s.recipe_quantity,
 (s.order_quantity * s.recipe_quantity) as orderd_weight,
 (s.order_quantity * s.recipe_quantity) * unit_cost as ingredient_cost
 FROM
(SELECT 
    o.item_id,
    i.sku,
    i.item_name,
    r.ing_id,
    ing.ing_name,
    SUM(o.quantity) AS order_quantity,
    ROUND((ing.ing_price/ing_weight),5) as unit_cost,
    r.quantity as recipe_quantity
FROM
    orders o
        LEFT JOIN
    item i ON o.item_id = i.item_id
        LEFT JOIN 
	recipe r ON i.sku = r.recipe_id
        LEFT JOIN 
	ingredient ing on r.ing_id=ing.ing_id
GROUP BY o.item_id , i.item_name , i.sku, r.ing_id,r.quantity,  ing.ing_name) AS s;


select * from stock_1;

    
SELECT 
    inv.item_id, ing.ing_name, inv.quantity
FROM
    inventory inv
        LEFT JOIN
    ingredient ing ON inv.item_id = ing.ing_id;

Use Pizza_db;

select * from inventory;
select* from ingredient;


SELECT
S2.ing_name,
S2.ing_id,
s2.total_ordered_weight,
(ing.ing_weight * inv.quantity) as weight_remaining_inv,
(ing.ing_weight * inv.quantity) - s2.total_ordered_weight as total_inv_remaining
FROM 
(SELECT 
    ing_name, ing_id, SUM(orderd_weight) AS total_ordered_weight
FROM
    stock_1
GROUP BY ing_name , ing_id)AS S2
LEFT JOIN
    inventory inv ON S2.ing_id = inv.item_id
LEFT JOIN
    ingredient ing ON inv.item_id = ing.ing_id;




# cal the number of hours the staff worked and payrate 

SELECT * from rota;
SELECT * FROM shift;
SELECT * FROM staff;


SELECT 
    r.shift_id,
    r.staff_id,
    sh.start_time,
    sh.end_time,
    S.first_name,
    s.last_name,
    s.hourly_rate,
    (HOUR(TIMEDIFF(end_time, start_time) * 60) + (MINUTE(TIMEDIFF(end_time, start_time)))) / 60 AS total_hours,
    (HOUR(TIMEDIFF(end_time, start_time) * 60) + (MINUTE(TIMEDIFF(end_time, start_time)))) / 60 * s.hourly_rate AS emp_pay
FROM
    rota r
        LEFT JOIN
    shift sh ON r.shift_id = sh.shift_id
        LEFT JOIN
    staff s ON s.staff_id = r.staff_id;









  








    
