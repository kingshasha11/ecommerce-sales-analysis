import pandas as pd
from database import get_engine

engine = get_engine()

query = """
SELECT DATE_FORMAT(order_purchase_timestamp, '%%Y-%%m') AS month,
SUM(price + freight_value) AS revenue
FROM orders o 
JOIN order_items oi ON o.order_id = oi.order_id
WHERE order_status = 'delivered'
GROUP BY month
ORDER BY month;
"""

monthly_sales = pd.read_sql(query, engine)

print(monthly_sales.head())
