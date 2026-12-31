CREATE TABLE fact_sales (
    Sales_Key SERIAL PRIMARY KEY,
    Order_ID VARCHAR(50),
    Customer_ID VARCHAR(50) REFERENCES dim_customers(Customer_ID),
    Product_ID VARCHAR(50) REFERENCES dim_products(Product_ID),
    Order_Date DATE,
    Order_Time TIME,
    Actual_Delivery_Date DATE,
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
    Delivery_Days INT 
);

INSERT INTO fact_sales (
    Order_ID, Customer_ID, Product_ID, Order_Date, Order_Time, Actual_Delivery_Date,
    Quantity, Unit_Price, Order_Value, Shipping_Cost, Coupon_Code,
    Coupon_Discount, Total_Amount, Payment_Mode, Order_Status, Rating, Review_Text, Delivery_Days
)
SELECT 
    Order_ID, 
    Customer_ID, 
    Product_ID, 
    Order_Date, 
    Order_Time, 
    
    CASE 
        WHEN Order_Status IN ('Delivered', 'Returned') THEN Delivery_Date 
        ELSE NULL 
    END AS Actual_Delivery_Date,
    
    Quantity, 
    Unit_Price, 
    Order_Value, 
    Shipping_Cost, 
    COALESCE(Coupon_Code, 'NO_COUPON'),
    COALESCE(Coupon_Discount, 0),        
    Total_Amount, 
    Payment_Mode, 
    Order_Status, 
    Rating, 
    Review_Text,
    
    CASE 
        WHEN Order_Status IN ('Delivered', 'Returned') THEN (Delivery_Date - Order_Date) 
        ELSE NULL 
    END AS Delivery_Days

FROM stg_sales;

DROP TABLE stg_sales;

CREATE INDEX idx_fact_customer ON fact_sales(Customer_ID);
CREATE INDEX idx_fact_product ON fact_sales(Product_ID);
CREATE INDEX idx_fact_order_date ON fact_sales(Order_Date);