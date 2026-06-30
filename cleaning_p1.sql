--Проверяю, правильно ли все загрузилось и импортировалось --
SELECT * FROM sales_data s
LIMIT 50;


--Считаю строки--
SELECT COUNT(*) FROM sales_data s ;


--Проверяю пустые ячейки--
SELECT * FROM sales_data s 
WHERE 
	s.transactions_id IS NULL
	OR
	s.sale_date IS NULL
	OR 
	s.sale_time IS NULL
	OR 
	s.customer_id IS NULL
	OR
	s.gender IS NULL
	OR 
	s.age IS NULL
	OR 
	s.category IS NULL
	OR
	s.quantiy IS NULL
	OR 
	s.price_per_unit IS NULL
	OR
	s.cogs IS NULL
	OR 
	s.total_sale  IS NULL;


--Подозрительно нет пустых ячеек, перепроверяю иначе--
SELECT DISTINCT s.transactions_id
FROM sales_data s 
ORDER BY s.transactions_id DESC ;

SELECT DISTINCT s.sale_date
FROM sales_data s 
ORDER BY s.sale_date ;

SELECT DISTINCT s.sale_time
FROM sales_data s 
ORDER BY s.sale_time DESC ;

SELECT DISTINCT s.customer_id
FROM sales_data s 
ORDER BY s.customer_id DESC ;

SELECT DISTINCT s.gender
FROM sales_data s 
ORDER BY s.gender DESC ;

SELECT DISTINCT s.age
FROM sales_data s 
ORDER BY s.age DESC ; --есть пустые--

SELECT DISTINCT s.category
FROM sales_data s 
ORDER BY s.category DESC ;

SELECT DISTINCT s.quantiy
FROM sales_data s 
ORDER BY s.quantiy DESC ; --есть пустые--

SELECT DISTINCT s.price_per_unit
FROM sales_data s 
ORDER BY s.price_per_unit DESC ; --есть пустые--

SELECT DISTINCT s.cogs
FROM sales_data s 
ORDER BY s.cogs DESC ; --есть пустые--

SELECT DISTINCT s.total_sale
FROM sales_data s 
ORDER BY s.total_sale DESC ; --есть пустые--


--Смотрю "поближе" на все строки с пустыми ячейками, чтобы понять, что с ними можно сделать--
SELECT *
FROM sales_data s 
WHERE s.age = '' or s.quantiy = '' or s.price_per_unit = '' or s.total_sale = '';


--Строки номер 11,12,13 - неинформативны по части покупок. 
--Они имеют пустые значения сразу в нескольких ключевых полях. 
--Так как восстановить информацию невозможно, удаляю строки из дальнейшего анализа.

DELETE FROM sales_data
WHERE quantiy = '' and price_per_unit = '' and total_sale = '';