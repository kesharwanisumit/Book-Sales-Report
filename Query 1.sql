-- 1) Retrieve all books in the "Fiction" genre:

SELECT 
    *
FROM
    books
WHERE
    genre = 'Fiction';


-- 2) Find books published after the year 1950:

SELECT 
    *
FROM
    books
WHERE
    published_year > '1950';


-- 3) List all customers from the Canada:

SELECT 
    *
FROM
    customers
WHERE
    country = 'Canada';


-- 4) Show orders placed in November 2023:

SELECT 
    *
FROM
    orders
WHERE
    order_date BETWEEN '2023-11-01' AND '2023-11-30';


-- 5) Retrieve the total stock of books available:

SELECT 
    SUM(stock) AS total_stock
FROM
    books
WHERE
    stock IS NOT NULL;


-- 6) Find the details of the most expensive book:

SELECT 
    *
FROM
    books
ORDER BY price DESC
LIMIT 1;


-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT 
    name, quantity
FROM
    customers
        JOIN
    orders ON customers.customer_id = orders.customer_id
WHERE
    quantity > 1
ORDER BY quantity ASC;


-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT 
    *
FROM
    orders
WHERE
    total_amount > 20;


-- 9) List all genres available in the Books table:

SELECT DISTINCT
    genre
FROM
    books;


-- 10) Find the book with the lowest stock:

SELECT 
    *
FROM
    books
ORDER BY stock ASC
LIMIT 1;


-- 11) Calculate the total revenue generated from all orders:

SELECT 
    SUM(total_amount) AS total_revenue
FROM
    orders;


-- Advance Questions : 

SELECT 
    b.genre, SUM(o.quantity) AS total_books_sold
FROM
    orders AS o
        JOIN
    books AS b ON o.book_id = b.book_id
GROUP BY b.genre;


-- 2) Find the average price of books in the "Fantasy" genre:

SELECT AVG(price) FROM books
WHERE genre="Fantasy";


-- 3) List customers who have placed at least 2 orders:

SELECT o.customer_id,c.name,COUNT(order_id)
FROM customers AS c
JOIN orders AS o
ON c.customer_id=o.customer_id
GROUP BY o.customer_id,c.name
HAVING COUNT(order_id)>=2;


-- 4) Find the most frequently ordered book:

SELECT b.title,COUNT(o.order_id) AS orderd
FROM books AS b
JOIN orders AS o
ON b.book_id=o.book_id
GROUP BY b.title
ORDER BY orderd DESC
LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT title,price
FROM books
WHERE genre="Fantasy"
ORDER BY price DESC
LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

SELECT b.title,b.author,SUM(o.quantity) AS total_quantity
FROM books AS b
JOIN orders AS o
ON b.book_id=o.book_id
GROUP BY b.author,b.title
ORDER BY total_quantity DESC;


-- 7) List the cities where customers who spent over $30 are located:

SELECT DISTINCT c.city,o.total_amount
FROM customers AS C
JOIN orders AS o
ON c.customer_id=o.customer_id
WHERE o.total_amount>30;


-- 8) Find the customer who spent the most on orders:

SELECT c.customer_id,c.name,SUM(o.total_amount) AS total_spent 
FROM customers AS c
JOIN orders AS o
ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_spent DESC
LIMIT 1;


-- 9) Calculate the stock remaining after fulfilling all orders:

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS remaining_quantity
FROM books AS b
LEFT JOIN orders AS o 
ON b.book_id=o.book_id
GROUP BY b.book_id
ORDER BY remaining_quantity DESC;