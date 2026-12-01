# NaijaMart Inventory Management Database

A beginner-friendly inventory management database project built with MySQL. This project demonstrates how SQL can be used to create a database, manage product records, retrieve inventory information, update product details, and delete records.

## Project Overview

NaijaMart is a fictional retail store. The project uses a sample inventory of 15 supermarket products across different categories, including groceries, snacks, beverages, dairy, frozen foods, household products, and personal care.

The sample product prices are represented in US dollars (USD).

## Technologies Used

- **MySQL** – Relational database management system.
- **MySQL Workbench** – Database administration and SQL query execution.
- **SQL** – Database creation, data manipulation, and retrieval.
- **Git and GitHub** – Version control and project hosting.

## Database Structure

The project uses a database named `naijamart_db` containing one table:

### Products Table

| Column | Data Type | Description |
|---|---|---|
| id | INT | Unique product identifier |
| name | VARCHAR(100) | Product name |
| description | TEXT | Product description |
| category | VARCHAR(100) | Product category |
| price | DECIMAL(10,2) | Product price |
| quantity | INT | Available stock |
| created_at | TIMESTAMP | Record creation date and time |

## SQL Operations Covered

This project demonstrates the following SQL operations:

1. **Database creation** – Creating and selecting the database.
2. **Table creation** – Defining columns, data types, and constraints.
3. **Data insertion** – Adding sample products using `INSERT`.
4. **Data retrieval** – Retrieving records with `SELECT`.
5. **Data filtering** – Filtering products using `WHERE`.
6. **Sorting records** – Arranging products using `ORDER BY`.
7. **Limiting results** – Restricting returned records using `LIMIT`.
8. **Updating records** – Modifying product prices and stock quantities using `UPDATE`.
9. **Deleting records** – Removing specific products using `DELETE`.

## Project Structure

```text
naijamart-inventory-management/
│
├── screenshots/
│   ├── 01-all-products.png
│   ├── 02-selected-columns-and-category.png
│   ├── 03_inserted_products.png
│   ├── 04-price-and-low-stock-filters.png
│   ├── 05-price-sorting.png
│   ├── 06-alphabetical-sorting.png
│   ├── 07-limiting-query-results.png
│   ├── 08-update-product-price.png
│   ├── 09-update-product-price-and-quantity.png
│   ├── 10-delete-product.png
│   └── 11-verify-product-deletion.png
│
├── naijamart_inventory.sql
└── README.md
```

## Getting Started

### Prerequisites

Before running this project, ensure you have:

- MySQL Server installed.
- MySQL Workbench installed.

### Installation and Setup

1. Clone the repository:

```bash
git clone https://github.com/biyiemmy/naijamart-inventory-management.git
```

2. Navigate into the project directory:

```bash
cd naijamart-inventory-management
```

3. Open MySQL Workbench and connect to your local MySQL server.

4. Open `naijamart_inventory.sql` in MySQL Workbench.

5. Execute the SQL statements section by section, following the order of the project.

**Note:** The script contains data modification and deletion examples. Do not repeatedly execute the entire script without checking the current database state.

## Screenshots

The `screenshots/` directory contains evidence of the SQL queries and their corresponding results in MySQL Workbench.

## Learning Outcomes

Through this project, I gained practical experience with:

- Creating and managing relational databases.
- Designing tables with appropriate data types and constraints.
- Inserting and retrieving records.
- Filtering and sorting query results.
- Updating existing records.
- Deleting records safely.
- Using MySQL Workbench to execute and verify SQL queries.
- Managing project changes with Git and GitHub.

## Repository

[View the NaijaMart Inventory Management Database on GitHub](https://github.com/biyiemmy/naijamart-inventory-management)

## Author

**Emmanuel Adebiyi**