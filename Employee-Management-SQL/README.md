# Employee Management & Payroll Analytics System

A MySQL portfolio project that models employee, department, salary, attendance and payroll-related data. It demonstrates relational database design and practical SQL querying for business reporting.

## Objectives
- Maintain employee and department records.
- Store salary and attendance information.
- Retrieve data using joins and subqueries.
- Analyze salary and attendance trends.
- Demonstrate views, stored procedures, triggers, indexes and transactions.

## Technology
- MySQL 8.0+
- MySQL Workbench (recommended)

## Database structure
- `departments`: department details.
- `employees`: employee profiles and department relationship.
- `salaries`: salary and bonus records.
- `attendance`: daily attendance records.
- `payroll`: monthly payroll result records.
- `salary_audit`: audit history for salary changes.

## Setup
1. Open MySQL Workbench and connect to your MySQL server.
2. Run `database/schema.sql`.
3. Run `data/sample_data.sql`.
4. Execute the query files in `queries/`.
5. Execute the advanced scripts in `advanced/` individually.

Run scripts in this order:
1. `database/schema.sql`
2. `data/sample_data.sql`
3. `queries/basic_queries.sql`
4. `queries/joins.sql`
5. `queries/subqueries.sql`
6. `queries/analytics.sql`
7. `advanced/views.sql`
8. `advanced/procedures.sql`
9. `advanced/triggers.sql`
10. `advanced/transactions.sql`

## Example business questions
- Which employees earn more than the company average?
- Which department has the highest average salary?
- Who has the second-highest distinct salary?
- Which employees have attendance below 80%?
- What is the total salary and bonus liability?

## Notes
This is a learning/demo database using fictional sample records. The `payroll` table is included as a schema foundation; the sample project does not claim to implement statutory tax, deductions, or a production payroll engine. The tax and net salary fields should be populated only after defining the applicable business rules.

## Skills demonstrated
SQL schema design, primary and foreign keys, constraints, CRUD, joins, aggregate functions, GROUP BY, HAVING, subqueries, views, stored procedures, triggers, indexes and transaction control.

## Suggested next improvements
- Add a leave-management table and leave approval workflow.
- Add salary history rules to ensure only one current salary per employee.
- Implement payroll generation with clearly documented tax and deduction assumptions.
- Add automated test queries and screenshots of query outputs.
