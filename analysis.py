# Import libraries
import pandas as pd
import matplotlib.pyplot as plt

# Load dataset
df = pd.read_csv("sales_data.csv", encoding='latin1')

# Preview data
print(df.head())

# -----------------------------
# Data Cleaning
# -----------------------------
df.drop_duplicates(inplace=True)
df.dropna(inplace=True)

# Convert date column
df['Order Date'] = pd.to_datetime(df['Order Date'])

# Create new columns
df['Month'] = df['Order Date'].dt.to_period('M')

# -----------------------------
# KPI Calculations
# -----------------------------
total_revenue = df['Sales'].sum()
total_orders = df.shape[0]
avg_order_value = total_revenue / total_orders

print("Total Revenue:", total_revenue)
print("Total Orders:", total_orders)
print("Average Order Value:", avg_order_value)

# -----------------------------
# Sales Trend (Monthly)
# -----------------------------
monthly_sales = df.groupby('Month')['Sales'].sum()

monthly_sales.plot(kind='line')
plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.show()

# -----------------------------
# Top Products
# -----------------------------
top_products = df.groupby('Product Name')['Sales'].sum().sort_values(ascending=False).head(10)

print("\nTop 10 Products:\n", top_products)

top_products.plot(kind='bar')
plt.title("Top 10 Products by Revenue")
plt.show()

# -----------------------------
# Category Analysis
# -----------------------------
category_sales = df.groupby('Category')['Sales'].sum()

print("\nCategory Performance:\n", category_sales)

category_sales.plot(kind='pie', autopct='%1.1f%%')
plt.title("Sales by Category")
plt.ylabel("")
plt.show()

# -----------------------------
# Region Analysis
# -----------------------------
region_sales = df.groupby('Region')['Sales'].sum()

print("\nRegion Performance:\n", region_sales)

region_sales.plot(kind='bar')
plt.title("Sales by Region")
plt.show()

# -----------------------------
# Profit Analysis (if available)
# -----------------------------
if 'Profit' in df.columns:
    profit_by_category = df.groupby('Category')['Profit'].sum()
    print("\nProfit by Category:\n", profit_by_category)

# -----------------------------
# Save Clean Data
# -----------------------------
df.to_csv("cleaned_sales_data.csv", index=False)
