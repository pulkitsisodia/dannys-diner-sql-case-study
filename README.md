# Danny's Diner SQL Case Study

Solutions for Case Study #1 from the [8 Week SQL Challenge](https://8weeksqlchallenge.com/) by Danny Ma, written in MySQL v8 and tested on [DB Fiddle](https://www.db-fiddle.com/f/2rM8RAnq7h5LLDTzZiRWcd/11585#).

<img width="1344" height="756" alt="banner" src="https://github.com/user-attachments/assets/d10c39e5-9114-4f46-affc-4f720f37425e" />


## Business Overview

Danny opened a small restaurant selling three menu items: sushi, curry, and ramen. The goal of this case study is to analyze customer ordering behavior, visit frequency, spending patterns, loyalty program impact, and points accumulation from the restaurant's sample data.

## Dataset Schema

All queries use three tables:

* `sales`: Records each purchase with `customer_id`, `order_date`, and `product_id`.
* `menu`: Maps `product_id` to `product_name` (`sushi`, `curry`, `ramen`) and `price` (`10`, `15`, `12`).
* `members`: Records `customer_id` and `join_date` for customers who joined the loyalty program (`A` on `2021-01-07`, `B` on `2021-01-09`).

## Questions Covered

1. Total amount spent by each customer.
2. Number of distinct days each customer visited the restaurant.
3. First menu item purchased by each customer.
4. Most purchased menu item across all customers and total purchase count.
5. Most popular item for each customer.
6. First item purchased by each customer after joining the loyalty program.
7. Item purchased just before each customer became a member.
8. Total items and amount spent by each member before joining.
9. Total points per customer ($1 = 10 points, 2x points multiplier on sushi).
10. Total points for customers A and B through January 31, 2021, with 2x points on all items during the first 7 days after joining (including `join_date`).

## Key Takeaways from the Sample Data

* Ramen is the most ordered item overall with 8 purchases across all customers.
* Customer A leads total spending and January loyalty points (1,370 points through `2021-01-31`), while customer B reaches 820 points through `2021-01-31`.
* Window functions (`DENSE_RANK`), conditional aggregation (`SUM(CASE WHEN ...)`), joins, and date filtering handle rankings, ties, and promotional windows.

## Files in This Repository

* `dannys_diner_queries.sql`: Table definitions, sample data inserts, and SQL queries for the case study questions.
* `README.md`: Project overview, schema notes, and summary of findings.



