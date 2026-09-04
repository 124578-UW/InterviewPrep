WITH monthly_sales AS (
    SELECT
        e.emp_id,
        e.name AS emp_name,
        e.dept_id,
        strftime('%Y-%m', s.sale_date) AS month,
        SUM(s.amount) AS monthly_total
    FROM sales s
    JOIN employees e ON s.emp_id = e.emp_id
    GROUP BY e.emp_id, e.name, e.dept_id, month
),

-- SQLite median pattern: use ROW_NUMBER + COUNT to find middle row(s)
emp_median AS (
    SELECT
        emp_id,
        emp_name,
        dept_id,
        AVG(monthly_total) AS median_monthly_sales
    FROM (
        SELECT
            emp_id,
            emp_name,
            dept_id,
            monthly_total,
            ROW_NUMBER() OVER (PARTITION BY emp_id ORDER BY monthly_total) AS rn,
            COUNT(*) OVER (PARTITION BY emp_id) AS cnt
        FROM monthly_sales
    )
    WHERE rn IN (cnt / 2 + 1, (cnt + 1) / 2 + (cnt % 2 = 0))  -- odd: middle; even: avg of two middle rows
    -- Simpler equivalent below:
    WHERE rn BETWEEN (cnt + 1) / 2 AND (cnt + 2) / 2
    GROUP BY emp_id, emp_name, dept_id
),

-- Department median: treat all employee-months in dept as one pool
dept_median AS (
    SELECT
        dept_id,
        AVG(monthly_total) AS dept_median
    FROM (
        SELECT
            dept_id,
            monthly_total,
            ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY monthly_total) AS rn,
            COUNT(*) OVER (PARTITION BY dept_id) AS cnt
        FROM monthly_sales
    )
    WHERE rn BETWEEN (cnt + 1) / 2 AND (cnt + 2) / 2
    GROUP BY dept_id
)

SELECT
    em.emp_id,
    em.emp_name AS name,
    d.name AS dept_name,
    ROUND(em.median_monthly_sales, 2) AS median_monthly_sales
FROM emp_median em
JOIN dept_median dm ON em.dept_id = dm.dept_id
JOIN departments d ON em.dept_id = d.dept_id
WHERE em.median_monthly_sales > dm.dept_median
ORDER BY median_monthly_sales DESC, emp_id ASC;