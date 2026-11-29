/*
 * Course:        Database Programming (2025/2026 - Second Semester)
 * Instructor:    Dr. Ala Abuthawabeh
 * Assignment:    Homework #1
 * DBMS:          Oracle Database (SQL & PL/SQL)
 * Student Name:  Yousef Roshdy Yousef Yousef
 * University ID: 202310741
 */

/* ============================================================================
 * Q1 - 1: Find the total number of orders placed by each customer.
 * ============================================================================ */
SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name
ORDER BY
    total_orders DESC,
    c.customer_id ASC;


/* ============================================================================
 * Q1 - 2: Retrieve customers who have placed more orders than the average
 *         number of orders per customer.
 * ============================================================================ */
WITH customer_order_stats AS (
    SELECT
        c.customer_id,
        c.name,
        COUNT(o.order_id) AS order_count,
        AVG(COUNT(o.order_id)) OVER () AS avg_orders_per_customer
    FROM Customers c
    LEFT JOIN Orders o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_id,
        c.name
)
SELECT
    customer_id,
    name,
    order_count
FROM customer_order_stats
WHERE order_count > avg_orders_per_customer
ORDER BY
    order_count DESC,
    customer_id ASC;


/* ============================================================================
 * Q1 - 3: Create an index on the customer_id column in the Orders table.
 * ============================================================================ */
CREATE INDEX idx_orders_customer_id
ON Orders (customer_id);


/* ============================================================================
 * Q1 - 4: Transaction to insert a new order and its corresponding order items,
 *         rolling back all changes if any step fails.
 * ============================================================================ */
DECLARE
    v_order_id     Orders.order_id%TYPE     := 1001;
    v_customer_id  Orders.customer_id%TYPE  := 1;
    v_order_date   Orders.order_date%TYPE   := DATE '2026-04-10';
    v_total_amount Orders.total_amount%TYPE := 120.00;
BEGIN
    INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
    VALUES (v_order_id, v_customer_id, v_order_date, v_total_amount);

    INSERT INTO Order_Items (item_id, order_id, product_name, quantity, price)
    VALUES (5001, v_order_id, 'Mechanical Keyboard', 2, 45.00);

    INSERT INTO Order_Items (item_id, order_id, product_name, quantity, price)
    VALUES (5002, v_order_id, 'USB-C Hub', 1, 30.00);

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/


/* ============================================================================
 * Q2 - A: Find the cumulative total sum for qty using SQL Window Functions.
 * ============================================================================ */
SELECT
    day,
    qty,
    SUM(qty) OVER (
        ORDER BY day ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumQty
FROM demand
ORDER BY day ASC;
