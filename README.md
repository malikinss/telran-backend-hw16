# HW16 – Advanced SQL Queries on Chinook Database

This project contains a set of analytical SQL queries written for the **Chinook** database.  
The tasks focus on revenue analysis, data validation, anomaly detection, and deeper insights into sales behavior and catalog structure.

---

## 📝 Task Definition

### 1. Tracks Never Sold

Tracks that have never appeared in any invoice line.  
**Fields:**

-   Track ID
-   Track name
-   Genre name
-   Artist name

---

### 2. Top 10 Tracks by Revenue

The 10 most profitable tracks based on aggregated invoice line revenue.  
Sorted by revenue (DESC), then artist name, then track name.  
**Fields:**

-   Track ID
-   Track name
-   Artist name

---

### 3. Top 5 Genres by Revenue

Genres producing the highest total revenue.  
Sorted by revenue (DESC), then genre name.  
**Fields:**

-   Genre ID
-   Genre name
-   Revenue

---

### 4. Invoices with Incorrect “Total” Values

Invoices where the stored `total` does not match the computed sum of its invoice lines.  
**Fields:**

-   Invoice ID

---

### 5. Albums Containing Tracks With Different Unit Prices

Albums that include tracks priced differently within the same album.  
**Fields:**

-   Album ID
-   Album name

---

## 📝 Description

This homework assignment explores more advanced `SQL` concepts such as aggregation, anomaly detection, `LEFT JOIN` logic, revenue computation, and data consistency validation.  
All tasks were performed against the **PostgreSQL version of the Chinook database**.

The objective was to deepen my understanding of how analytical `SQL` can reveal business insights, detect inconsistencies, and highlight structural patterns within a real-world dataset.

---

## 🎯 Purpose

The main goals I set for this assignment were:

-   Strengthening my analytical `SQL` skills
-   Practicing aggregations, revenue calculations, and `GROUP BY` logic
-   Detecting data anomalies (incorrect totals, inconsistent album pricing)
-   Understanding how sales behavior is reflected in relational data
-   Applying `LEFT JOIN`s, HAVING clauses, and subqueries in practical scenarios

These competencies are highly valuable for backend engineering, data analytics, and BI development.

---

## 🔍 How It Works

Each query focuses on a real analytical use case:

### ✔ Track Sales Analysis

Identify tracks that have **never** been purchased.

### ✔ Revenue Insights

Calculate total generated revenue per track and per genre.

### ✔ Data Integrity Validation

Compare stored invoice totals to computed totals from invoice lines to detect mismatches or missing data.

### ✔ Pricing Consistency Check

Find albums where tracks have different pricing, which may indicate data quality issues.

All queries follow clean formatting, intuitive naming, and optimized JOIN structures.

---

## 🗺️ ER Diagram (Chinook Database)

The diagram below illustrates the core tables used in this assignment.

![Diagram](./diagram.png)

---

## 📜 Output Example

Examples of potential outputs include:

-   _Track “Out of Exile” — Never Sold_
-   _Top Revenue Track: “The Trooper” by Iron Maiden — $25.65_
-   _Genre “Rock” generating the highest cumulative revenue_
-   _Invoice #87 marked as inconsistent due to mismatched totals_
-   _Album “Greatest Hits” flagged for inconsistent track pricing_

Actual results depend on the Chinook dataset.

---

## 📦 Usage

1. Install PostgreSQL
2. Import the database:

```bash
psql -U your_user -f chinook.sql
```

3. Run the `SQL` queries in your preferred environment:

-   pgAdmin
-   DataGrip
-   DBeaver
-   psql CLI
-   Any PostgreSQL-compatible editor

The queries are fully tested on the standard Chinook sample dataset.

---

## ✅ Dependencies

-   PostgreSQL
-   Chinook database schema
-   Any `SQL` execution environment

---

## 📊 Project Status

-   ✔️ Fully completed
-   ✔️ All queries tested and validated
-   ✔️ Clean, maintainable, and production-ready `SQL`

---

## 📄 License

MIT License

---

## 🧮 Conclusion

This homework allowed me to significantly deepen my understanding of analytical `SQL` — from revenue aggregation to data validation and anomaly detection.
By working with realistic relational data from the Chinook schema,
I strengthened my ability to uncover insights, verify data integrity, and reason about pricing and sales structures through `SQL` alone.

These tasks helped me sharpen the kind of analytical thinking required in backend development,
business intelligence, and data engineering roles.

Great work — my analytical `SQL` skills just leveled up. 🚀

---

Made with ❤️ and `SQL` by **Sam-Shepsl Malikin** 🎓
