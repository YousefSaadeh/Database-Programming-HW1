# Database Programming — Homework #1

- **Student Name:** Yousef Roshdy Yousef Yousef
- **University ID:** 202310741
- **Course:** Database Programming (2025/2026 Second Semester)
- **Instructor:** Dr. Ala Abuthawabeh
- **DBMS:** Oracle Database (SQL & PL/SQL)

---

## Repository Structure

| File | Description |
| :--- | :--- |
| `solution.sql` | Oracle SQL and PL/SQL solutions for Q1 (Parts 1–4) and Q2 (Part A). |
| `README.md` | Student information, solution overview, and theoretical explanation for Q1 (Part 5). |

---

## Q1 (Part 5): What Are ACID Properties?

**ACID** is an acronym representing four fundamental properties that guarantee reliability and data integrity during database transaction processing:

1. **Atomicity (All-or-Nothing):**
   A transaction is treated as a single indivisible unit of work. Either every operation within the transaction completes successfully (`COMMIT`), or none of its effects are applied (`ROLLBACK`). For example, in Q1 (Part 4), if inserting any row into `Order_Items` fails, the insertion into `Orders` is automatically rolled back so no incomplete order remains in the database.

2. **Consistency:**
   A transaction must transition the database from one valid state to another while enforcing all defined integrity rules—including primary keys, foreign keys, data types, `CHECK` constraints, `NOT NULL` constraints, and triggers. Any operation that violates these rules aborts the transaction.

3. **Isolation:**
   Concurrent transactions execute independently without interfering with one another or exposing uncommitted intermediate changes. Isolation prevents concurrency anomalies such as dirty reads, non-repeatable reads, and phantom reads (implemented in Oracle primarily through Multi-Version Concurrency Control, MVCC, with `READ COMMITTED` as the default isolation level).

4. **Durability:**
   Once a transaction is committed, its changes are permanently recorded in non-volatile storage (via redo logs and datafiles in Oracle) and persist even in the event of a system crash, power outage, or hardware failure.

---

## Technical Implementation Notes

- **Q1.1:** Uses `LEFT JOIN` with `COUNT(o.order_id)` to ensure customers with zero orders are accurately included with a count of `0`.
- **Q1.2:** Uses a Common Table Expression (CTE) combined with the analytic function `AVG(COUNT(o.order_id)) OVER ()` to calculate the per-customer order average in a single pass without redundant table scans.
- **Q1.3:** Creates a standard B-Tree index (`idx_orders_customer_id`) on `Orders(customer_id)` to optimize joins and foreign-key lookups.
- **Q1.4:** Uses an Oracle PL/SQL block with `%TYPE` anchoring, an ANSI date literal (`DATE 'YYYY-MM-DD'`), and an `EXCEPTION WHEN OTHERS` handler to execute `ROLLBACK` and re-raise the error upon failure.
- **Q2.A:** Uses `SUM(qty) OVER (ORDER BY day ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)` to compute an exact row-by-row running total (`cumQty`) ordered by `day`.
```[cite: 1, 2]
