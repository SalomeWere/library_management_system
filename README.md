# library_management_system

A relational database that manages books in a library, authors ,member registration ,penalties( overdue payments or damaged books) ,and book loans.

DATABASE SCHEMA
The database is comprised of 6 tables such as the following:
1.Members: Stores information containing the members registration details and personal information.
2.Employees: Tracks all librarians that process loans.
3.Books: Stores library book catologs
4.Authors: Holds author names and details about each book
5.Book_borrowed: Contains book loans, all dates associated with the loan, the librarians responsible for each loan, and the retuned state of each book.
6. Penalties: Tracks any overdue payment and references reasons for fee. Describes any settlment status and there fee amounts

TECHNOLOGY USED
Database: MySQL
Database client: DBeaver

HOW TO RUN
1.Clone this repository or download the .sql file
2.Open Dbeaver or MySQL Workbench
3.Create a new database
4.Open and execute script to open tables, constraints,and relationships
