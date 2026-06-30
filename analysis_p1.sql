--Сколько у нас транзакций, клиентов и категорий товаров (общий обзор)?
--Сколько всего транзакций?
SELECT COUNT(transactions_id) AS total_transactions
FROM sales_data;

--Сколько уникальных покупателей?
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM sales_data;

--Какие есть категории?
SELECT DISTINCT s.category
FROM sales_data s;


--Какие категории товаров приносят наибольший доход?
SELECT
    s.category,
    COUNT(*) AS total_orders,
    ROUND(AVG(s.total_sale), 2) AS avg_order_value,
    SUM(s.total_sale) AS total_revenue
FROM sales_data s
GROUP BY category
ORDER BY total_revenue DESC;


--Знакомимся с покупателями
SELECT
    gender,
    COUNT(*) AS total_transactions,
    ROUND(AVG(total_sale), 2) AS avg_order_value,
    ROUND(AVG(age), 2) AS avg_age
FROM sales_data
GROUP BY gender;


--Средний возраст покупателей по категориям товаров
SELECT
    category,
    ROUND(AVG(age), 2) AS avg_customer_age
FROM sales_data
GROUP BY category
ORDER BY avg_customer_age DESC;


--Когда клиенты покупают чаще: утром, днем или вечером? 
--Для анализа разделим смены на время до 12, с 12 до 17 и после 17 часов соответсственно.
SELECT 
	CASE 
		WHEN STRFTIME('%H', sale_time) < '12' THEN 'morning'
		WHEN STRFTIME('%H', sale_time) <= '17' THEN 'afternoon'
		ELSE 'evening'
	END as shift,
	COUNT (s.transactions_id ) as total_orders,
	ROUND(AVG(total_sale), 2) AS avg_order_value,
	SUM(s.total_sale ) as total_revenue
FROM sales_data s 
GROUP BY shift ;


--Самый прибыльный месяц
SELECT 
	STRFTIME('%Y', s.sale_date) as year,
	STRFTIME('%m', s.sale_date) as month,
	ROUND(AVG(s.total_sale), 2) as sales,
	RANK()OVER(PARTITION BY STRFTIME('%Y', s.sale_date) 
		ORDER BY ROUND(AVG(s.total_sale), 2) DESC) as rnk
FROM sales_data s 
GROUP BY "year" , "month" 
ORDER BY rnk ;


--Кто наши самые ценные клиенты?
SELECT 
	s.customer_id,
	COUNT(*) as total_orders,
	ROUND(AVG(s.total_sale), 2) as avg_money,
	SUM(s.total_sale) as total_revenue
FROM sales_data s 
GROUP BY customer_id 
ORDER BY total_revenue DESC
LIMIT 5;


--Сколько покупок с ценой выше средней?
SELECT
    COUNT(*) AS total_transactions
FROM sales_data
WHERE total_sale > (
    SELECT AVG(total_sale)
    FROM sales_data);

--В какой категории самая высокая средняя стоимость заказа?
SELECT
    category,
    ROUND(AVG(total_sale), 2) AS avg_order_value
FROM sales_data
GROUP BY category
ORDER BY avg_order_value DESC;