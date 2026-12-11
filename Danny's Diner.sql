CREATE TABLE sales (
  customer_id VARCHAR(1),
  order_date DATE,
  product_id INTEGER
);

INSERT INTO sales
  (customer_id, order_date, product_id)
VALUES
  ('A', '2021-01-01', '1'),
  ('A', '2021-01-01', '2'),
  ('A', '2021-01-07', '2'),
  ('A', '2021-01-10', '3'),
  ('A', '2021-01-11', '3'),
  ('A', '2021-01-11', '3'),
  ('B', '2021-01-01', '2'),
  ('B', '2021-01-02', '2'),
  ('B', '2021-01-04', '1'),
  ('B', '2021-01-11', '1'),
  ('B', '2021-01-16', '3'),
  ('B', '2021-02-01', '3'),
  ('C', '2021-01-01', '3'),
  ('C', '2021-01-01', '3'),
  ('C', '2021-01-07', '3');

CREATE TABLE menu (
  product_id INTEGER,
  product_name VARCHAR(5),
  price INTEGER
);

INSERT INTO menu
  (product_id, product_name, price)
VALUES
  ('1', 'sushi', '10'),
  ('2', 'curry', '15'),
  ('3', 'ramen', '12');

CREATE TABLE members (
  customer_id VARCHAR(1),
  join_date DATE
);

INSERT INTO members
  (customer_id, join_date)
VALUES
  ('A', '2021-01-07'),
  ('B', '2021-01-09');


/* --------------------
   Case Study Questions
   --------------------*/

-- 1. What is the total amount each customer spent at the restaurant?

SELECT s.customer_id, sum(m.price) as total_sales
FROM sales as s
JOIN menu as m 
ON s.product_id = m.product_id
GROUP BY s.customer_id;


-- 2. How many days has each customer visited the restaurant?

SELECT customer_id , COUNT(DISTINCT order_date) as 'no of days'
FROM sales 
GROUP BY customer_id;


-- 3. What was the first item from the menu purchased by each customer?

SELECT DISTINCT t.customer_id, t.product_name 
FROM
(
SELECT s.customer_id, s.order_date, m.product_name,
DENSE_RANK() OVER(PARTITION BY s.customer_id ORDER BY s.order_date) as rnk 
FROM sales as s
JOIN menu as m
ON s.product_id= m.product_id
)t 
where rnk =1;

-- 4. What is the most purchased item on the menu and how many times was it purchased by all customers?

SELECT m.product_name,count(s.product_id) as total_purchase
from sales as s
JOIN menu as m
on s.product_id= m.product_id
group by m.product_name
order by total_purchase desc
limit 1;

-- 5. Which item was the most popular for each customer?

SELECT t.customer_id, t.product_name, t.order_count,
DENSE_RANK() OVER (PARTITION BY t.customer_id ORDER BY t.order_count DESC
) AS rnk
FROM (
SELECT s.customer_id, m.product_name, COUNT(*) AS order_count FROM sales AS s
JOIN menu AS m
ON s.product_id = m.product_id
GROUP BY s.customer_id, m.product_name
) AS t
where rnk =1;

-- 6. Which item was purchased first by the customer after they became a member?

select t.customer_id, t.product_name
FROM
(
select s.customer_id, m.product_name,
dense_rank() over(partition by s.customer_id order by s.order_date) as rnk
from menu as m
join sales as s
on m.product_id =  s.product_id
join members as mb 
on s.customer_id= mb.customer_id
where s.order_date > mb.join_date
)t
where rnk =1;

-- 7. Which item was purchased just before the customer became a member?
select t.customer_id, t.product_name
FROM
(
select s.customer_id, m.product_name,
dense_rank() over(partition by s.customer_id order by s.order_date desc) as rnk
from menu as m
join sales as s
on m.product_id =  s.product_id
join members as mb 
on s.customer_id= mb.customer_id
where mb.join_date >s.order_date
)t
where rnk =1;


-- 8. What is the total items and amount spent for each member before they became a member?

select s.customer_id, count(distinct m.product_id) as total_items,
sum(m.price) as price
from menu as m
join sales as s
on m.product_id = s.product_id
join members as mb
on s.customer_id = mb.customer_id
where mb.join_date > s.order_date
group by s.customer_id;

-- 9.  If each $1 spent equates to 10 points and sushi has a 2x points multiplier - how many points would each customer have?

select s.customer_id,
sum(
case when m.product_name = 'sushi' THEN m.price * 20
else m.price * 10
end
) as total_points
from menu as m
join sales as s
on m.product_id = s.product_id
group by customer_id;

-- 10. In the first week after a customer joins the program (including their join date) they earn 2x points on all items, not just sushi - how many points do customer A and B have at the end of January?

select s.customer_id, 
sum(
case
  when s.order_date between mb.join_date     and date_add(mb.join_date, interval 6  day)
  then m.price * 20
  when m.product_name= 'sushi' then m.price *20
  else m.price *10
  end
) as total_points
from 
menu as m 
join sales as s
on m.product_id = s.product_id
join members as mb
on mb.customer_id = s.customer_id
where s.order_date <= '2021-01-31'
group by s.customer_id
order by total_points DESC;


