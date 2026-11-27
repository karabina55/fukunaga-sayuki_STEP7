1.SELECT * FROM users;

2.SELECT * FROM users WHERE created_at LIKE '2024%';

3.SELECT * FROM users WHERE age < 30 AND gender = 'female';

4.SELECT * FROM products;

5.SELECT 
users.id AS ID,
users.name AS 'ユーザー名',
orders.order_date AS '注文日'
FROM users
LEFT JOIN orders
ON users.id = orders.user_id;

6.SELECT 
order_items.id AS ID,
products.product_name AS '商品名',
products.price AS '単価',
order_items.quantity AS '数量',
products.price * order_items.quantity AS '金額'
FROM order_items
LEFT JOIN products
ON products.id = order_items.product_id;

7.SELECT
    users.id,
    users.name AS 'ユーザー名',
    COUNT(orders.id) AS '注文件数'
FROM users
LEFT JOIN orders 
ON users.id = orders.user_id
GROUP BY users.id, users.name;

8.SELECT 
users.id,
users.name,
SUM(products.price * order_items.quantity) AS '総購入金額'
FROM users 
LEFT JOIN orders ON users.id = orders.user_id
LEFT JOIN order_items ON order_items.order_id = orders.id
LEFT JOIN products ON products.id = order_items.product_id
GROUP BY users.id, users.name;

9.SELECT 
users.id,
users.name,
SUM(products.price * order_items.quantity) AS '総購入金額'
FROM users 
LEFT JOIN orders ON users.id = orders.user_id
LEFT JOIN order_items ON order_items.order_id = orders.id
LEFT JOIN products ON products.id = order_items.product_id
GROUP BY users.id, users.name
ORDER BY '総購入金額' DESC
LIMIT 1;

10.SELECT
products.product_name,
SUM(order_items.quantity)
FROM products
LEFT JOIN order_items
ON products.id = order_items.product_id
GROUP BY  products.product_name;

11.SELECT users.*
FROM users
WHERE NOT EXISTS (
    SELECT 1
    FROM orders
    WHERE orders.user_id = users.id
);

12.SELECT order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;

13.SELECT DISTINCT users.name
FROM users
JOIN orders
    ON users.id = orders.user_id
JOIN order_items
    ON orders.id = order_items.order_id
JOIN products
    ON order_items.product_id = products.id
WHERE products.product_name = 'テレビ';

14.SELECT
orders.order_date AS '注文日',
users.name AS 'ユーザー名',
products.product_name AS '商品名',
order_items.quantity AS '数量',
SUM(products.price * order_items.quantity) AS '合計金額'
FROM users 
LEFT JOIN orders ON users.id = orders.user_id
LEFT JOIN order_items ON order_items.order_id = orders.id
LEFT JOIN products ON products.id = order_items.product_id
GROUP BY orders.order_date, users.name, products.product_name, order_items.quantity;

15.SELECT
products.product_name,
SUM(order_items.quantity) AS '最大数'
FROM products
LEFT JOIN order_items
ON products.id = order_items.product_id
GROUP BY  products.product_name
ORDER BY '最大数' DESC
LIMIT 1;

16.WITH totals AS (
    SELECT
        products.id,
        products.product_name,
        SUM(order_items.quantity) AS total_quantity
    FROM products
    JOIN order_items
        ON products.id = order_items.product_id
    GROUP BY products.id, products.product_name
),
ranked AS (
    SELECT
        id,
        product_name,
        total_quantity,
        RANK() OVER (ORDER BY total_quantity DESC) AS ranking
    FROM totals
)
SELECT product_name, total_quantity
FROM ranked
WHERE ranking = 1;

17.SELECT products.*
FROM products
LEFT JOIN order_items
    ON products.id = order_items.product_id
WHERE order_items.product_id IS NULL;

18.CREATE INDEX idx_product_id ON order_items (product_id);

19.WITH order_totals AS (
    SELECT
        orders.user_id,
        orders.id AS order_id,
        SUM(products.price * order_items.quantity) AS order_amount
    FROM orders
    JOIN order_items
        ON orders.id = order_items.order_id
    JOIN products
        ON order_items.product_id = products.id
    GROUP BY orders.user_id, orders.id
)
SELECT
    users.id,
    users.name,
    AVG(order_totals.order_amount) AS average_order_amount
FROM users
JOIN order_totals
    ON users.id = order_totals.user_id
GROUP BY users.id, users.name;

20.SELECT
users.id,
users.name,
MAX(orders.order_date) AS '最新日'
FROM users 
LEFT JOIN orders
ON users.id = orders.user_id
GROUP BY users.id, users.name;

21.INSERT INTO users (id, name, age, gender, created_at)
VALUES
(6, '中村愛', 25, 'female', '2025-06-01');

22.INSERT INTO products (id, product_name, price)
VALUES
(6, 'エアコン', 60000);

23.INSERT INTO orders (id, user_id, order_date)
VALUES
(7, 1, '2025-06-10');

24.INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES
(10, 6, 1, 1);

25.UPDATE users SET age = 24 WHERE id = 4;

26.UPDATE products
SET price = price * 1.10;

27.UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-05-01';

28.UPDATE orders
SET user_id = NULL
WHERE user_id = 5;

DELETE FROM users
WHERE id = 5;

29.DELETE FROM order_items
WHERE order_id = 5;

30.DELETE FROM products
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items
    WHERE order_items.product_id = products.id
);

