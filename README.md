# PokeSQL

This project contains a collection of SQL scripts for creating and managing the **PokeSQL** database.

## Getting Started

To set up the database from scratch, you must run the files in order.  
The **first step** is to create the database schema.

### 1. Create the Database Schema
Run the following file first:
- **`1_schema_firsttable.sql`** – Defines the initial database schema and creates the first table(s).

### 2. Add Users
- **`2_users.sql`** – Inserts initial user data into the database.

### 3. Create Additional Tables
- **`3_tables.sql`** – Creates the remaining database tables and relationships.

---

## Request Operations

These scripts demonstrate CRUD operations on the database:

- **`create_request.sql`** – Inserts new data.
- **`delete_request.sql`** – Deletes data by specific criteria.
- **`get_request_sample.sql`** – Retrieves sample data from the database.
- **`update_request.sql`** – Updates existing data.
- **`update_request_sample.sql`** – Example of an update operation with sample data.

---

## Usage

1. Open your preferred SQL client or use the command line.
2. Run `1_schema_firsttable.sql` to create the database schema.
3. Run `2_users.sql` and `3_tables.sql` to complete the database structure and add initial data.
4. Use the request scripts for CRUD operations.

---

## Requirements
- A running SQL database server (e.g., PostgreSQL, MySQL, or the specific database engine your scripts target).
- Proper permissions to create tables, insert, update, and delete data.

---

