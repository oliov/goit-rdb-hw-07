SELECT id, date, 
  YEAR(date) AS year, 
  MONTH(date) AS month, 
  DAY(date) AS day 
FROM orders
;

SELECT id, date, 
  (date + INTERVAL 1 DAY) AS 'date_plus_1_day' 
FROM orders
;

SELECT id, date, 
  CAST(UNIX_TIMESTAMP(date) AS UNSIGNED INT) AS unix_time 
FROM orders
;

SELECT * 
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' - INTERVAL 1 DAY AND '1996-10-08 00:00:00'
;

SELECT id, date, JSON_OBJECT("id",id, "date",date) AS as_json FROM orders
;
