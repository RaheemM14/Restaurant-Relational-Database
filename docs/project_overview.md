# Project Overview: Restaurant & Catering Relational Database

In lieu of pasting the assignment PDF here, I have decided to simply summarize its requirements.
This is not only to illustrate what was required, but also how my database exceeds the requirements.

## Objective
The goal of this project is to design, normalize, implement, and populate a relational database for a restaurant. The system tracks menu dishes, ingredient nutrition and allergen data, unit-to-gram conversions, and large-scale catering events.

## Core Data & Schema Requirements
* **Base Entities:** Start with four core concepts:
  * `dishes` — at least 6 entries with cuisine type, meal type, and ingredient quantities.
  * `ingredients` — nutrition per 100g including calories, cholesterol, sodium, protein, carbohydrates, and peanut/egg allergen flags.
  * `convert_to_grams` — unit-to-gram conversion factors.
  * `deliver_batch` — catering event ID, batch date, dish name, order count, driver name, and delivery time slot.
* **Extensions:** Expand the schema with at least 2 to 3 additional entities, including weak entities.
* **Business Rules & Normalization:** Define custom business rules for the restaurant, explain how those rules are enforced, and document the modeling and BCNF decomposition decisions behind the final schema.

## Required SQL Queries
The query script must answer at least the following three questions, with additional complex queries encouraged:
1. **Simple Query:** Find all ingredients required for a specific dish.
2. **Nutrient Content:** Calculate the total protein content for a specific dish based on the quantities of its ingredients.
3. **Complex Query:** Identify all dishes that use an ingredient that is primarily a protein.

## Deliverables
1. **ER Diagram & Design Rationale:** A final entity-relationship diagram accompanied by commentary explaining the modeling choices and business rules.
2. **DDL Script:** SQL `CREATE TABLE` statements (and constraints/triggers) implementing the schema.
3. **DML Script:** SQL `INSERT` statements populating the database with sample data.
4. **Query Script:** A SQL file containing the required queries and brief comments explaining each one.
