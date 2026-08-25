import pandas as pd

df = pd.read_csv("project3_dataset.csv")

df = df.drop_duplicates()

df = df.drop_duplicates(subset=["OrderID"])

df["Date"] = pd.to_datetime(df["Date"], errors="coerce")
df["Date"] = df["Date"].dt.strftime("%Y-%m-%d")

text_columns = [
    "Product",
    "ShippingAddress",
    "PaymentMethod",
    "OrderStatus",
    "ReferralSource"
]

for column in text_columns:
    df[column] = df[column].astype(str).str.strip()

df["UnitPrice"] = pd.to_numeric(df["UnitPrice"], errors="coerce").round(2)
df["TotalPrice"] = pd.to_numeric(df["TotalPrice"], errors="coerce").round(2)

df.to_csv("cleaned_dataset.csv", index=False)

print("Cleaned dataset created successfully!")
print("Rows:", len(df))
print("Columns:", len(df.columns))