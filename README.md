# Customer Orders & Sales Database System

## Project Overview
This project implements a relational database system using **MS SQL Server** to manage information about:
- Sales persons
- Customers
- Orders and order details
- Items sold

The system is designed in **Third Normal Form (3NF)** to ensure data integrity, eliminate redundancy, and support accurate reporting.  
Both **SQL** and **Python** are used to populate and analyze the database, simulating real-world enterprise database workflows.

---

## Technologies Used
- **Database:** Microsoft SQL Server
- **SQL:** DDL, DML, Views, Functions, Stored Procedures
- **Python:** Jupyter Notebook
- **Libraries:** `pyodbc`, `pandas`, `matplotlib`
- **Environment:** ODBC Driver for SQL Server

---

## Database Design
The database consists of the following entities:
- **SalesPerson**
- **Customer**
- **Item**
- **Order**
- **OrderDetail**

Key design features:
- Fully normalized to **3NF**
- Primary and foreign keys enforce referential integrity
- One-to-many relationships between SalesPerson → Customer and Customer → Order
- Many-to-many relationship between Order and Item resolved using OrderDetail

---

## SQL Implementation
All SQL logic is contained in **one single `.sql` file**, as required.

### SQL Objects Included
- **DDL Statements**
  - Create tables with primary and foreign keys
- **DML Statements**
  - Insert **25+ records per table**
- **Views**
  - Customers and their sales person
  - Most expensive item purchased by each customer
  - Most expensive item sold by each sales person
  - Total purchase amount of every item per customer
- **Function**
  - Converts item prices from USD to EUR
- **Stored Procedure**
  - Inserts a new sales person with validation

📄 **File:** `all_objects.sql`

---

## Python (Jupyter Notebook)
A Jupyter notebook is used to interact with the SQL Server database programmatically.

### Python Tasks
- Connect to SQL Server using `pyodbc`
- Insert **25+ records into each table**
- Retrieve data using SQL queries
- Load results into pandas DataFrames
- Create visualizations using matplotlib:
  - Sales by customer (all time)
  - Sales by state (all time)

📓 **File:** `capstone_notebook.ipynb`

---

## How to Run the Project

### Prerequisites
- Microsoft SQL Server
- ODBC Driver 17 or 18 for SQL Server
- Python 3.x
- Jupyter Notebook

### Python Dependencies
```bash
pip install pyodbc pandas matplotlib
