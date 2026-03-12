import pandas as pd
from database import get_engine

def clean_data():
    engine = get_engine()

    query = """
    SELECT 
        o.order_id,
        o.customer_id,
        o.order_purchase_timestamp,
        oi.price,
        oi.freight_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered';
    """

    df = pd.read_sql(query, engine)

    # Nettoyage
    df["order_purchase_timestamp"] = pd.to_datetime(df["order_purchase_timestamp"])
    df["total_price"] = df["price"] + df["freight_value"]

    df = df.dropna()
    df = df.drop_duplicates()

    df["order_month"] = df["order_purchase_timestamp"].dt.to_period("M")

    return df


if __name__ == "__main__":
    clean_df = clean_data()
    print(clean_df.head())

