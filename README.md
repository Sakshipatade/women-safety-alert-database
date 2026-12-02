# Women Safety Alert Database


A MySQL database project that demonstrates how emergency alerts and safety-related complaints can be stored, related, queried, and summarized using relational database concepts.

> **Important:** This project uses fictional sample records only. It is an educational database demonstration, not a live emergency-response service. Sample counts must not be interpreted as verified real-world safety rankings.

## Features

- Store users, locations, emergency alerts, and complaints
- Connect related records using primary keys and foreign keys
- Retrieve combined information using `INNER JOIN` and `LEFT JOIN`
- Filter, sort, group, and summarize records
- Analyze sample alert and complaint counts by location, type, and status
- Use `HAVING`, subqueries, and `CASE`
- Create reusable SQL views
- Add indexes and inspect query plans with `EXPLAIN`

## Tech Stack

- MySQL
- SQL

## Database Structure

```mermaid
erDiagram
    USERS ||--o{ EMERGENCY_ALERTS : creates
    USERS ||--o{ COMPLAINTS : submits
    LOCATIONS ||--o{ EMERGENCY_ALERTS : records
    LOCATIONS ||--o{ COMPLAINTS : records

    USERS {
        int user_id PK
        varchar full_name
        varchar email
        timestamp created_at
    }

    LOCATIONS {
        int location_id PK
        varchar area_name
        varchar city
        varchar state
    }

    EMERGENCY_ALERTS {
        int alert_id PK
        int user_id FK
        int location_id FK
        varchar alert_type
        text description
        timestamp alert_time
        varchar status
    }

    COMPLAINTS {
        int complaint_id PK
        int user_id FK
        int location_id FK
        varchar complaint_type
        text description
        date incident_date
        timestamp report_date
        varchar status
    }
```

## Project Structure

```text
women-safety-alert-database/
├── 01_create_database.sql
├── 02_insert_sample_data.sql
├── 03_basic_queries.sql
├── 04_joins_and_analysis.sql
├── 05_advanced_queries.sql
├── 06_views_and_indexes.sql
└── README.md
```

## Setup and Run

1. Install and start MySQL.
2. Open MySQL Workbench or the MySQL command-line client.
3. Run the SQL files in this order:

   1. `01_create_database.sql`
   2. `02_insert_sample_data.sql`
   3. `03_basic_queries.sql`
   4. `04_joins_and_analysis.sql`
   5. `05_advanced_queries.sql`
   6. `06_views_and_indexes.sql`

For the command line, from the project directory you can run each file with:

```bash
mysql -u your_username -p < 01_create_database.sql
```

Replace `your_username` with your MySQL username. Enter your password when prompted. Repeat for each file in order.

**Sample data note:** `02_insert_sample_data.sql` inserts fixed example IDs and is intended to be run once on a fresh database. If you run it again, duplicate-key errors may occur. To start over, back up anything important before dropping the demonstration database and recreating it.

## SQL Concepts Demonstrated

- Database and table creation
- Primary keys and foreign keys
- `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, and default values
- `ON DELETE SET NULL`
- `SELECT`, `WHERE`, `ORDER BY`, and `IN`
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions: `COUNT` and `AVG`
- `GROUP BY` and `HAVING`
- Subqueries
- Conditional logic with `CASE`
- Date filtering
- Views
- Indexes and `EXPLAIN`

## Scope and Limitations

The included data is small and fictional, intended to demonstrate SQL functionality. Query plans and performance depend on the database engine, data volume, indexes, and optimizer decisions. An index does not guarantee that MySQL will use it for every query, especially with a small dataset.

The project does not implement a user-facing application, live location tracking, emergency dispatch, or verified incident reporting.
