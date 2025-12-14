create database capstone_project;
use capstone_project;

/* =========================
   DDL - Create Tables
   ========================= */

CREATE TABLE dbo.SalesPerson
(
    SalesPersonID INT NOT NULL PRIMARY KEY,
    SalesPersonFirstName NVARCHAR(50) NOT NULL,
    SalesPersonLastName  NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE dbo.Customer
(
    CustomerID   INT NOT NULL PRIMARY KEY,
    CustomerName NVARCHAR(100) NOT NULL,
    CustomerState CHAR(2) NOT NULL,
    SalesPersonID INT NOT NULL,
    CONSTRAINT FK_Customer_SalesPerson
        FOREIGN KEY (SalesPersonID) REFERENCES dbo.SalesPerson(SalesPersonID)
);
GO

CREATE TABLE dbo.Item
(
    ItemID INT NOT NULL PRIMARY KEY,
    ItemName NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE dbo.[Order]
(
    OrderNumber INT NOT NULL PRIMARY KEY,
    OrderDate DATE NOT NULL,
    CustomerID INT NOT NULL,
    CONSTRAINT FK_Order_Customer
        FOREIGN KEY (CustomerID) REFERENCES dbo.Customer(CustomerID)
);
GO

CREATE TABLE dbo.OrderDetail
(
    OrderDetailID INT NOT NULL PRIMARY KEY,
    OrderNumber INT NOT NULL,
    ItemID INT NOT NULL,
    ItemQuantity INT NOT NULL,
    ItemPriceUSD DECIMAL(10,2) NOT NULL,
    CONSTRAINT CK_OrderDetail_Quantity CHECK (ItemQuantity > 0),
    CONSTRAINT CK_OrderDetail_Price CHECK (ItemPriceUSD >= 0),
    CONSTRAINT FK_OrderDetail_Order
        FOREIGN KEY (OrderNumber) REFERENCES dbo.[Order](OrderNumber),
    CONSTRAINT FK_OrderDetail_Item
        FOREIGN KEY (ItemID) REFERENCES dbo.Item(ItemID)
);
GO

/* Helpful indexes (optional but nice) */
CREATE INDEX IX_Customer_SalesPersonID ON dbo.Customer(SalesPersonID);
CREATE INDEX IX_Order_CustomerID ON dbo.[Order](CustomerID);
CREATE INDEX IX_OrderDetail_OrderNumber ON dbo.OrderDetail(OrderNumber);
CREATE INDEX IX_OrderDetail_ItemID ON dbo.OrderDetail(ItemID);
GO

/* =========================
   DML - Insert Data (25+ per table)
   ========================= */

-- 25 SalesPeople
INSERT INTO dbo.SalesPerson (SalesPersonID, SalesPersonFirstName, SalesPersonLastName)
VALUES
(1,'Ava','Moore'), (2,'Liam','Clark'), (3,'Mia','Hall'), (4,'Noah','Allen'), (5,'Emma','Young'),
(6,'Olivia','King'), (7,'Ethan','Wright'), (8,'Sophia','Scott'), (9,'Lucas','Green'), (10,'Amelia','Baker'),
(11,'Mason','Adams'), (12,'Isabella','Nelson'), (13,'Logan','Carter'), (14,'Harper','Mitchell'), (15,'Elijah','Perez'),
(16,'Evelyn','Roberts'), (17,'James','Turner'), (18,'Charlotte','Phillips'), (19,'Benjamin','Campbell'), (20,'Abigail','Parker'),
(21,'Henry','Evans'), (22,'Emily','Edwards'), (23,'Alexander','Collins'), (24,'Sofia','Stewart'), (25,'Daniel','Sanchez');
GO

-- 25 Customers (states + assigned salespeople)
INSERT INTO dbo.Customer (CustomerID, CustomerName, CustomerState, SalesPersonID)
VALUES
(101,'Northside Clinic','IL',1),
(102,'Lakeside Health','MI',2),
(103,'Sunrise Family Practice','WI',3),
(104,'Riverbend Medical','IN',4),
(105,'Prairie Care Center','MN',5),
(106,'Pine Valley Hospital','OH',6),
(107,'Cedar Wellness','IA',7),
(108,'Metro Diagnostics','TX',8),
(109,'Coastal Urgent Care','CA',9),
(110,'Mountain View Pediatrics','CO',10),
(111,'Evergreen Internal Medicine','WA',11),
(112,'Desert Springs Clinic','AZ',12),
(113,'Bay Area Cardiology','CA',13),
(114,'Capitol City Health','DC',14),
(115,'Blue Ridge Ortho','VA',15),
(116,'Gulfside Primary Care','FL',16),
(117,'Peachtree Family Health','GA',17),
(118,'Liberty Women’s Health','PA',18),
(119,'Broadway ENT','NY',19),
(120,'Southtown Imaging','IL',20),
(121,'Redstone Oncology','AL',21),
(122,'Highland Neuro','MA',22),
(123,'Silver Lake Rehab','UT',23),
(124,'Oakwood Dental','MI',24),
(125,'Summit General Hospital','CO',25);
GO

-- 25 Items
INSERT INTO dbo.Item (ItemID, ItemName)
VALUES
(1001,'Stethoscope'),
(1002,'Blood Pressure Cuff'),
(1003,'Thermometer'),
(1004,'Pulse Oximeter'),
(1005,'Glucometer'),
(1006,'Syringe Pack'),
(1007,'Bandage Roll'),
(1008,'Hand Sanitizer'),
(1009,'Medical Gloves Box'),
(1010,'Surgical Mask Box'),
(1011,'IV Starter Kit'),
(1012,'Antiseptic Wipes'),
(1013,'Nebulizer'),
(1014,'EKG Electrodes'),
(1015,'Wheelchair Rental'),
(1016,'Crutches'),
(1017,'Splint Kit'),
(1018,'Otoscope'),
(1019,'Speculum Pack'),
(1020,'Urine Test Strips'),
(1021,'Rapid Flu Test Kit'),
(1022,'COVID Test Kit'),
(1023,'Cholesterol Test Kit'),
(1024,'First Aid Kit'),
(1025,'Sharps Container');
GO

-- 25 Orders (OrderNumber + date + customer)
INSERT INTO dbo.[Order] (OrderNumber, OrderDate, CustomerID)
VALUES
(5001,'2025-01-05',101),
(5002,'2025-01-10',102),
(5003,'2025-01-15',103),
(5004,'2025-01-18',104),
(5005,'2025-01-22',105),
(5006,'2025-02-02',106),
(5007,'2025-02-07',107),
(5008,'2025-02-12',108),
(5009,'2025-02-18',109),
(5010,'2025-02-24',110),
(5011,'2025-03-03',111),
(5012,'2025-03-08',112),
(5013,'2025-03-14',113),
(5014,'2025-03-19',114),
(5015,'2025-03-25',115),
(5016,'2025-04-02',116),
(5017,'2025-04-09',117),
(5018,'2025-04-15',118),
(5019,'2025-04-22',119),
(5020,'2025-04-29',120),
(5021,'2025-05-06',121),
(5022,'2025-05-12',122),
(5023,'2025-05-18',123),
(5024,'2025-05-25',124),
(5025,'2025-06-01',125);
GO

-- 25+ OrderDetails (quantity includes some > 1)
INSERT INTO dbo.OrderDetail (OrderDetailID, OrderNumber, ItemID, ItemQuantity, ItemPriceUSD)
VALUES
(9001,5001,1001,1,89.99),
(9002,5001,1009,2,24.50),
(9003,5002,1002,1,42.00),
(9004,5002,1010,3,19.99),
(9005,5003,1003,2,9.75),
(9006,5003,1008,5,6.25),
(9007,5004,1004,1,34.95),
(9008,5004,1012,4,8.50),
(9009,5005,1005,1,29.99),
(9010,5005,1020,2,12.99),
(9011,5006,1011,1,55.00),
(9012,5006,1006,3,15.49),
(9013,5007,1007,4,4.25),
(9014,5007,1010,2,19.99),
(9015,5008,1022,2,39.95),
(9016,5008,1009,2,24.50),
(9017,5009,1021,3,22.00),
(9018,5009,1008,4,6.25),
(9019,5010,1013,1,120.00),
(9020,5010,1014,2,18.75),
(9021,5011,1015,1,250.00),
(9022,5011,1016,2,32.00),
(9023,5012,1018,1,74.99),
(9024,5013,1024,2,45.00),
(9025,5014,1025,1,60.00),
(9026,5015,1019,3,11.25),
(9027,5016,1023,2,28.00),
(9028,5017,1017,1,39.99),
(9029,5018,1012,6,8.50),
(9030,5019,1001,1,89.99),
(9031,5020,1002,1,42.00),
(9032,5021,1022,1,39.95),
(9033,5022,1013,1,120.00),
(9034,5023,1004,1,34.95),
(9035,5024,1006,5,15.49),
(9036,5025,1015,1,250.00);
GO

/* ============================================================
   FUNCTION: Convert USD to EUR
   ============================================================ */
CREATE FUNCTION dbo.fn_USDToEUR
(
    @UsdAmount DECIMAL(10,2),
    @UsdToEurRate DECIMAL(10,4) = 0.9200
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN ROUND(@UsdAmount * @UsdToEurRate, 2);
END;
GO

/* ============================================================
   STORED PROCEDURE: Insert a new Sales Person
   ============================================================ */
CREATE PROCEDURE dbo.usp_InsertSalesPerson
    @SalesPersonID INT,
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.SalesPerson WHERE SalesPersonID = @SalesPersonID)
    BEGIN
        RAISERROR('SalesPersonID already exists.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.SalesPerson (SalesPersonID, SalesPersonFirstName, SalesPersonLastName)
    VALUES (@SalesPersonID, @FirstName, @LastName);
END;
GO

/* ============================================================
   VIEWS
   ============================================================ */

-- 1) List of Customers and their Sales Person
CREATE VIEW dbo.vw_CustomersWithSalesPerson
AS
SELECT
    c.CustomerID,
    c.CustomerName,
    c.CustomerState,
    sp.SalesPersonID,
    sp.SalesPersonFirstName,
    sp.SalesPersonLastName
FROM dbo.Customer c
JOIN dbo.SalesPerson sp
    ON c.SalesPersonID = sp.SalesPersonID;
GO

-- 2) Most expensive item purchased by each customer (by unit price)
CREATE VIEW dbo.vw_MostExpensiveItemPerCustomer
AS
WITH Ranked AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        i.ItemName,
        od.ItemPriceUSD,
        ROW_NUMBER() OVER (PARTITION BY c.CustomerID ORDER BY od.ItemPriceUSD DESC) AS rn
    FROM dbo.Customer c
    JOIN dbo.[Order] o ON o.CustomerID = c.CustomerID
    JOIN dbo.OrderDetail od ON od.OrderNumber = o.OrderNumber
    JOIN dbo.Item i ON i.ItemID = od.ItemID
)
SELECT CustomerID, CustomerName, ItemName, ItemPriceUSD
FROM Ranked
WHERE rn = 1;
GO

-- 3) Most expensive item sold by each Sales Person (by unit price)
CREATE VIEW dbo.vw_MostExpensiveItemPerSalesPerson
AS
WITH Ranked AS
(
    SELECT
        sp.SalesPersonID,
        sp.SalesPersonFirstName,
        sp.SalesPersonLastName,
        i.ItemName,
        od.ItemPriceUSD,
        ROW_NUMBER() OVER (PARTITION BY sp.SalesPersonID ORDER BY od.ItemPriceUSD DESC) AS rn
    FROM dbo.SalesPerson sp
    JOIN dbo.Customer c ON c.SalesPersonID = sp.SalesPersonID
    JOIN dbo.[Order] o ON o.CustomerID = c.CustomerID
    JOIN dbo.OrderDetail od ON od.OrderNumber = o.OrderNumber
    JOIN dbo.Item i ON i.ItemID = od.ItemID
)
SELECT SalesPersonID, SalesPersonFirstName, SalesPersonLastName, ItemName, ItemPriceUSD
FROM Ranked
WHERE rn = 1;
GO

-- 4) Total purchase amount of every item for all orders by each customer
CREATE VIEW dbo.vw_TotalPurchaseByItemPerCustomer
AS
SELECT
    c.CustomerID,
    c.CustomerName,
    i.ItemName,
    SUM(od.ItemQuantity * od.ItemPriceUSD) AS TotalSpentUSD
FROM dbo.Customer c
JOIN dbo.[Order] o ON o.CustomerID = c.CustomerID
JOIN dbo.OrderDetail od ON od.OrderNumber = o.OrderNumber
JOIN dbo.Item i ON i.ItemID = od.ItemID
GROUP BY c.CustomerID, c.CustomerName, i.ItemName;
GO

/* ============================================================
   Quick checks (optional)
   ============================================================ */
SELECT COUNT(*) AS SalesPeopleCount FROM dbo.SalesPerson;
SELECT COUNT(*) AS CustomersCount FROM dbo.Customer;
SELECT COUNT(*) AS ItemsCount FROM dbo.Item;
SELECT COUNT(*) AS OrdersCount FROM dbo.[Order];
SELECT COUNT(*) AS OrderDetailsCount FROM dbo.OrderDetail;

-- Example usage of function:
SELECT dbo.fn_USDToEUR(100.00, 0.92) AS EurAmount;

-- Example usage of procedure:
-- EXEC dbo.usp_InsertSalesPerson @SalesPersonID=26, @FirstName='Nora', @LastName='Brooks';
GO
