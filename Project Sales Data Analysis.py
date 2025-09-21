#!/usr/bin/env python
# coding: utf-8

# In[1]:


import pandas as pd 
import matplotlib.pyplot as plt 


# In[2]:


df = pd.read_csv("advanced_sales_data.csv")


# In[3]:


df["OrderDate"] = pd.to_datetime(df["OrderDate"])


# ## Run GroupBy on OrderDate (Monthly) and see how NetSales has evolved over the years.

# In[8]:


Monthly_Sales = df.groupby(pd.Grouper(key="OrderDate", freq="ME"))["NetSales"].sum().reset_index()
print(Monthly_Sales.head())


# #### Monthly sales development chart

# In[9]:


plt.figure(figsize=(12,5))
plt.plot(Monthly_Sales["OrderDate"],Monthly_Sales["NetSales"], marker="o")
plt.title("Monthly Net Sales Over Time")
plt.xlabel("Month")
plt.ylabel("NetSales")
plt.show()


# ## Customers who spent more than 50000

# In[20]:


high_value_customers = df.groupby("OrderDate")["NetSales"].sum().reset_index()
high_value_customers = high_value_customers[high_value_customers["NetSales"] > 50000 ] 
print(high_value_customers.head(10))


# ## Average Discount per Region

# In[21]:


avg_discount_by_region = df.groupby("Region")["Discount"].mean().reset_index()
print(avg_discount_by_region)


# ## Merge between customers (CustomerID, Region) and sales (OrderID, NetSales)

# In[24]:


Customers_df = df[["CustomerID", "Region"]].drop_duplicates()
Sales_df = df[["OrderID", "CustomerID", "NetSales"]]
merged_df = pd.merge(Sales_df, Customers_df, on="CustomerID", how="left")
print(merged_df.head(10))


# ## Profit Distribution Using Histogram

# In[25]:


plt.figure(figsize=(8,5))
plt.hist(df["Profit"], bins=30, edgecolor="black")
plt.title("Profit Distribution")
plt.xlabel("Profit")
plt.ylabel("Frequency")
plt.show()


# In[ ]:




