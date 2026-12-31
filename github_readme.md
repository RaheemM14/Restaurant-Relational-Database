# Restaurant & Catering Relational Database (CSCI 331)

A relational database designed and implemented in **PostgreSQL** to manage a restaurant's menu, ingredient nutrition and allergen tracking, supplier sourcing, staff assignments, on-site dining events, and off-site catering deliveries.

Built as a course project for **CSCI 331 (Databases)** to satisfy BCNF modeling principles, business rules, and complex multi-table integrity constraints.

---

## Entity-Relationship Diagram

![ER Diagram](docs/er_diagram.png)

> For the full design process—including initial table layouts, BCNF merging decisions, and the beta diagram prior to the 3-way `deliver_batch_part` relationship—see [`docs/design_rationale.pdf`](docs/design_rationale.pdf).

---

## Schema Overview

The database consists of **8 entity tables** (including 1 weak entity) and **5 relationship tables**:

### Entities
| Table | Description |
| :--- | :--- |
| `chef` | Kitchen staff, specialty cuisine, start date, and contact info. |
| `dish` | Menu items categorized by cuisine and meal type (`Appetizer`, `Entree`, `Dessert`). |
| `ingredient` | Nutritional facts per 100g, allergen flags (`has_peanuts`, `has_eggs`), and cup-to-gram conversion (`mass_g_per_cup`). |
| `supplier` | Ingredient vendors, locations, and food safety ratings. |
| `dining_event` | On-site events with host details, descriptions, dates, and time slots. |
| `event_attendee` | *Weak entity* tied to `dining_event`. Stores RSVP details, seating, and dietary restrictions. |
| `deliver_batch` | Off-site catering delivery headers with destination address, contact info, and delivery window. |
| `driver` | Delivery staff, specialty, start date, and contact info. |

### Relationships
| Table | Description |
| :--- | :--- |
| `cooks` | Maps chefs to the dishes they are qualified to prepare. |
| `features` | Recipe mapping between dishes and ingredients (in cups). |
| `supplies` | Links suppliers to ingredients along with `price_dollars_per_g`. |
| `served_at` | Tracks dishes and requested quantities for on-site `dining_event` records. |
| `deliver_batch_part` | 3-way relationship linking `deliver_batch`, `dish`, and `driver` with order counts and batch dates. |

---

## Business Rules & Integrity Constraints

In addition to `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, and `CHECK` constraints (such as requiring at least an email or phone number for chefs, drivers, attendees, and delivery batches), the DDL enforces **total participation constraints** using PostgreSQL **deferrable constraint triggers** (`PL/pgSQL`):

* **`verify_supplied`** – Every `ingredient` must be linked to at least one `supplier` in `supplies`.
* **`verify_suppliable`** – Every `supplier` must supply at least one `ingredient` in `supplies`.
* **`verify_featurable`** – Every `dish` must contain at least one `ingredient` in `features`.
* **`verify_actually_cooks`** – Every `chef` must be assigned to at least one `dish` in `cooks`.
* **`verify_deliver_batch_has_parts`** – Every `deliver_batch` must have at least one entry in `deliver_batch_part`.

> **Note:** Because these triggers are `DEFERRABLE INITIALLY DEFERRED`, all `INSERT` statements in `02_sample_data_dml.sql` are wrapped inside a single `BEGIN; ... COMMIT;` transaction block so constraints are validated at commit time.

Deletion behavior is also enforced at the foreign key level:
* **`ON DELETE CASCADE`**: Deleting a `dining_event` automatically removes its associated `event_attendee` and `served_at` records.
* **`ON DELETE RESTRICT`**: A `driver`, `dish`, or `deliver_batch` cannot be deleted while referenced in an active `deliver_batch_part`.

---

## Getting Started (PostgreSQL)

1. **Create a database** (via `psql` or pgAdmin):
   ```sql
   CREATE DATABASE restaurant_db;
   ```

2. **Run the SQL scripts in order:**
   ```bash
   psql -d restaurant_db -f sql/01_schema_ddl.sql
   psql -d restaurant_db -f sql/02_sample_data_dml.sql
   psql -d restaurant_db -f sql/03_sample_queries.sql
   ```

*(If running in a GUI like pgAdmin or DBeaver, execute the full contents of `01_schema_ddl.sql` first, then run `02_sample_data_dml.sql` as a single transaction.)*

---

## Sample Queries Included

`sql/03_sample_queries.sql` demonstrates analytical and operational queries across the schema, including:
* Listing all ingredients and cup quantities required for each dish
* Calculating total **protein content** (in grams) per dish using cup-to-gram conversions
* Finding dishes that use a **primary protein ingredient** (`protein_per_100g > 10`)
* Identifying **attendees with dietary restrictions** for a specific event (e.g., *Italian Food Festival*)
* Summing total dish quantities requested for each on-site dining event
* Computing **total calories** and aggregating **allergen flags** (`peanuts`, `eggs`) per dish
* Estimating **raw material procurement cost** per dish from supplier pricing
* Finding the **safest supplier** for each ingredient based on `safety_rating`

---

## Repository Contents

* [`docs/project_specifications.pdf`](docs/project_specifications.pdf) – Original CSCI 331 assignment prompt and requirements.
* [`docs/design_rationale.pdf`](docs/design_rationale.pdf) – Modeling decisions, BCNF decomposition notes, boss rules, and beta ER diagram.
* [`docs/er_diagram.png`](docs/er_diagram.png) – Final Entity-Relationship diagram.
* [`sql/01_schema_ddl.sql`](sql/01_schema_ddl.sql) – Table definitions, constraints, and PL/pgSQL triggers.
* [`sql/02_sample_data_dml.sql`](sql/02_sample_data_dml.sql) – Sample dataset (8 dishes, 16 ingredients, 3 suppliers, 3 chefs, 2 drivers, 2 dining events, 2 delivery batches) wrapped in a transaction.
* [`sql/03_sample_queries.sql`](sql/03_sample_queries.sql) – Sample SQL queries with explanatory comments.