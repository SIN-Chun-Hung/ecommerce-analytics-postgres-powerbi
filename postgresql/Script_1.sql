CREATE TABLE dim_customers (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(15),
    Age INT,
    Age_Group VARCHAR(20),
    Date_of_Birth DATE,
    Email VARCHAR(150),
    Phone VARCHAR(20),
    City VARCHAR(100),
    State VARCHAR(100),
    Pincode VARCHAR(20),
    Registration_Date DATE,
    Customer_Tier VARCHAR(50),
    Total_Orders INT,
    Total_Spent NUMERIC(12, 2)
);

CREATE TABLE dim_products (
    Product_ID VARCHAR(50) PRIMARY KEY,
    Product_Name TEXT,
    Category VARCHAR(100),
    Brand VARCHAR(100),
    Original_Price NUMERIC(10, 2),
    Discount_Percent NUMERIC(5, 2),
    Discount_Amount NUMERIC(10, 2),
    Selling_Price NUMERIC(10, 2),
    Stock_Quantity INT,
    Weight_kg NUMERIC(6, 2),
    Avg_Rating NUMERIC(3, 2),
    Total_Reviews INT
);

CREATE TABLE stg_sales (
    Order_ID VARCHAR(50),
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Order_Date DATE,
    Order_Time TIME,
    Delivery_Date DATE,
    Quantity INT,
    Unit_Price NUMERIC(10, 2),
    Order_Value NUMERIC(12, 2),
    Shipping_Cost NUMERIC(10, 2),
    Coupon_Code VARCHAR(50),
    Coupon_Discount NUMERIC(10, 2),
    Total_Amount NUMERIC(12, 2),
    Payment_Mode VARCHAR(50),
    Order_Status VARCHAR(50),
    Rating NUMERIC(3, 2),
    Review_Text TEXT,
    City VARCHAR(100),            
    State VARCHAR(100),           
    Customer_Age INT,             
    Customer_Age_Group VARCHAR(20)
);

-- \copy dim_customers FROM 'C:\Users\HUNG\OneDrive\Desktop\Folder2\customers.csv' DELIMITER ',' CSV HEADER;
-- \copy dim_products FROM 'C:\Users\HUNG\OneDrive\Desktop\Folder2\products.csv' DELIMITER ',' CSV HEADER;
-- \copy stg_sales FROM 'C:\Users\HUNG\OneDrive\Desktop\Folder2\sales.csv' DELIMITER ',' CSV HEADER;


