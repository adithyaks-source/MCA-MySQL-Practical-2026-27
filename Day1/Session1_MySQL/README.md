\# Library Database



\*\*Course:\*\* MySQL Practical  

\*\*Session:\*\* MySQL Basics  

\*\*Topic:\*\* Library Database Design  

\*\*Database Name:\*\* library\_db



\## 1. Project Overview



Library Database is a beginner-level MySQL practical exercise that demonstrates how to create and manage a relational database for a library.



The project includes the creation of two tables, defining SQL constraints, verifying table structures, and retrieving records using SQL queries.



The database manages information about books and library members while maintaining data integrity through different SQL constraints.



\## 2. Technologies Used



\- \*\*Database:\*\* MySQL Community Server 8.x

\- \*\*Tool:\*\* MySQL Workbench

\- \*\*Language:\*\* SQL



\*\*Compatibility:\*\* CHECK constraints are enforced by MySQL 8.0.16 and later.



\## 3. Database Structure



\*\*Database Name:\*\* `library\_db`



The database contains two tables:



| Table | Purpose |

|---|---|

| book | Stores book details such as title, ISBN, price, and publication year. |

| member | Stores library member details such as name, email, membership type, and age. |



\### Table 1: BOOK



| Column | Data Type | Constraint |

|---|---|---|

| book\_id | INT | PRIMARY KEY, AUTO\_INCREMENT |

| title | VARCHAR(100) | NOT NULL |

| isbn | VARCHAR(20) | UNIQUE |

| price | DECIMAL(10,2) | CHECK (price > 0) |

| publication\_year | INT | CHECK (publication\_year >= 1900) |



\### Table 2: MEMBER



| Column | Data Type | Constraint |

|---|---|---|

| member\_id | INT | PRIMARY KEY, AUTO\_INCREMENT |

| member\_name | VARCHAR(100) | NOT NULL |

| email | VARCHAR(100) | UNIQUE |

| membership\_type | VARCHAR(30) | DEFAULT 'Regular' |

| age | INT | CHECK (age >= 18) |



\## 4. Constraints Demonstrated



The following SQL constraints are implemented in the database:



| Constraint | Applied To | Purpose |

|---|---|---|

| PRIMARY KEY | book\_id, member\_id | Uniquely identifies each record. |

| AUTO\_INCREMENT | ID columns | Automatically generates IDs. |

| NOT NULL | title, member\_name | Prevents mandatory fields from being empty. |

| UNIQUE | isbn, email | Prevents duplicate values. |

| CHECK | price | Ensures the price is greater than zero. |

| CHECK | publication\_year | Ensures the publication year is 1900 or later. |

| CHECK | age | Ensures member age is 18 or above. |

| DEFAULT | membership\_type | Assigns Regular if no membership type is provided. |



\## 5. Default Values and Validation Rules



The database uses the following validation rules:



\*\*Book:\*\*

\- Price must be greater than zero.

\- Publication year must be 1900 or later.

\- ISBN values must be unique.



\*\*Member:\*\*

\- Member name is mandatory.

\- Email addresses must be unique.

\- Membership type defaults to `Regular`.

\- Member age must be 18 or above.



\## 6. Data Insertion



The current SQL script focuses on database creation, table creation, and verification.



No sample records are inserted into the BOOK or MEMBER tables.



Therefore, the SELECT queries display empty result sets until records are inserted.



\## 7. How to Execute



\### Option A: MySQL Workbench



1\. Open MySQL Workbench.

2\. Connect to your local MySQL server.

3\. Open a new SQL query tab.

4\. Execute the database creation statement.

5\. Select the database using `USE library\_db;`.

6\. Execute the BOOK table creation statement.

7\. Execute the MEMBER table creation statement.

8\. Run `SHOW TABLES;` to verify the tables.

9\. Execute the DESCRIBE queries to check table structures.

10\. Execute the SELECT queries to retrieve records.



\*\*Execution Tip:\*\* If the database already exists, the `CREATE DATABASE IF NOT EXISTS` statement will not create another database. You can continue using the existing database.



\## 8. Useful Verification Queries



The following SQL queries are used to verify the database.



\### Select Database



```sql

USE library\_db;

```



\### Display All Tables



```sql

SHOW TABLES;

```



\### View BOOK Table Structure



```sql

DESCRIBE book;

```



\### View MEMBER Table Structure



```sql

DESCRIBE member;

```



\### Retrieve All Book Records



```sql

SELECT \* FROM book;

```



\### Retrieve All Member Records



```sql

SELECT \* FROM member;

```



\## 9. Learning Outcomes



After completing this practical, a student should be able to:



\- Create a MySQL database.

\- Select an active database.

\- Create tables using suitable data types.

\- Define primary keys and auto-increment columns.

\- Apply NOT NULL and UNIQUE constraints.

\- Implement CHECK constraints.

\- Set default values using DEFAULT.

\- Verify table structures using DESCRIBE.

\- Display database tables using SHOW TABLES.

\- Retrieve records using SELECT statements.



\## 10. Files



The project contains the following files:



\*\*Library\_Database.sql\*\*



Complete SQL script containing:

\- Database creation.

\- Database selection.

\- BOOK table creation.

\- MEMBER table creation.

\- SQL constraints.

\- Table verification queries.

\- Data retrieval queries.



\*\*README.md\*\*



Project documentation containing:

\- Project overview.

\- Technologies used.

\- Database structure.

\- Table details.

\- Constraints demonstrated.

\- Execution instructions.

\- Verification queries.

\- Learning outcomes.



\## Conclusion



The Library Database practical demonstrates the basic concepts of relational database design using MySQL. It provides practical knowledge of database creation, table creation, SQL constraints, default values, table verification, and data retrieval.



\*\*End of README\*\*

