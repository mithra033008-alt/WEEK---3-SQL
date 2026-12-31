PRAGMA foreign_keys = ON;

CREATE TABLE Customer (
    Customer_ID   TEXT PRIMARY KEY,
    Customer_Name TEXT NOT NULL,
    Phone         TEXT,
    Email         TEXT,
    City          TEXT
);

CREATE TABLE Product (
    Product_ID   TEXT PRIMARY KEY,
    Product_Name TEXT NOT NULL,
    Category     TEXT NOT NULL,
    Unit_Price   NUMERIC NOT NULL CHECK (Unit_Price >= 0),
    Brand        TEXT
);

CREATE TABLE Sales_Order (
    Order_ID     TEXT PRIMARY KEY,
    Order_Date   TEXT NOT NULL,
    Customer_ID  TEXT NOT NULL,
    Order_Status TEXT NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE Order_Item (
    Order_Item_ID TEXT PRIMARY KEY,
    Order_ID      TEXT NOT NULL,
    Product_ID    TEXT NOT NULL,
    Quantity      INTEGER NOT NULL CHECK (Quantity > 0),
    Unit_Price    NUMERIC NOT NULL CHECK (Unit_Price >= 0),
    FOREIGN KEY (Order_ID) REFERENCES Sales_Order(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE Payment (
    Payment_ID     TEXT PRIMARY KEY,
    Order_ID       TEXT NOT NULL UNIQUE,
    Payment_Date   TEXT,
    Amount_Paid    NUMERIC NOT NULL CHECK (Amount_Paid >= 0),
    Payment_Method TEXT,
    Payment_Status TEXT NOT NULL,
    FOREIGN KEY (Order_ID) REFERENCES Sales_Order(Order_ID)
);

INSERT INTO Customer (Customer_ID, Customer_Name, Phone, Email, City)
SELECT Customer_ID, Customer_Name, Phone, Email, City
FROM stg_Customer;

INSERT INTO Product (Product_ID, Product_Name, Category, Unit_Price, Brand)
SELECT Product_ID, Product_Name, Category, Unit_Price, Brand
FROM stg_Product;

INSERT INTO Sales_Order (Order_ID, Order_Date, Customer_ID, Order_Status)
SELECT Order_ID, Order_Date, Customer_ID, Order_Status
FROM stg_Sales_Order;

INSERT INTO Order_Item (Order_Item_ID, Order_ID, Product_ID, Quantity, Unit_Price)
SELECT Order_Item_ID, Order_ID, Product_ID, Quantity, Unit_Price
FROM stg_Order_Item;

INSERT INTO Payment (Payment_ID, Order_ID, Payment_Date, Amount_Paid, Payment_Method, Payment_Status)
SELECT Payment_ID, Order_ID, Payment_Date, Amount_Paid, Payment_Method, Payment_Status
FROM stg_Payment;

SELECT 'Customer' AS Table_Name, COUNT(*) AS Total_Records FROM Customer
UNION ALL
SELECT 'Product', COUNT(*) FROM Product
UNION ALL
SELECT 'Sales_Order', COUNT(*) FROM Sales_Order
UNION ALL
SELECT 'Order_Item', COUNT(*) FROM Order_Item
UNION ALL
SELECT 'Payment', COUNT(*) FROM Payment;

PRAGMA foreign_keys;
PRAGMA foreign_key_check;


