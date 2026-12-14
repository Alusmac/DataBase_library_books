📚 DataBase library books

Project Description

The Library Management System is a database project developed using PostgreSQL. Its purpose is to manage library operations, including books, authors, publishers, readers, staff, book copies, loans, and fines.

The project demonstrates practical database administration and SQL programming skills, from database design and data manipulation to security, backup, recovery, monitoring, and scalability.

🛠️ Technologies

Database: PostgreSQL

Language: SQL

Tools: PyCharm, PostgreSQL, pgAdmin

Version Control: Git and GitHub

🗂️ Database Structure

The database consists of the following main tables:

publishers – stores publisher information.

books – stores book details.

authors – stores author information.

book_authors – connects books and authors.

readers – stores library reader information.

staff – stores employee information.

copies – manages physical book copies.

loans – records book borrowing and returns.

fines – manages overdue fines.

audit_log – records changes in the database.

📌 Project Features

The project covers 24 practical database development and administration topics:

Database creation and relational schema design

Data insertion, updating, and deletion

SELECT queries and filtering

JOIN operations

Subqueries

Views

Functions and stored procedures

Triggers and automated auditing

Indexes and query optimization

Database normalization

Transactions and ACID properties

Error handling

Write-Ahead Logging (WAL)

Durability and crash recovery

Database backup and restoration

Backup management and retention

Disaster recovery

Database security and user roles

Monitoring and logging

Database scaling

Table partitioning

Database synchronization

Replication concepts and scalability

📁 Project Structure

Library-Management-System/
│
├── 01_create_tables.sql
├── 02_insert_data.sql
├── 03_select_queries.sql
├── 04_joins.sql
├── 05_subqueries.sql
├── 06_views.sql
├── 07_functions_procedures.sql
├── 08_triggers.sql
├── 09_indexes_explain.sql
├── 10_normalization.sql
├── 11_transactions_acid.sql
├── 12_error_handling.sql
├── 13_wal_logging.sql
├── 14_durability_crash_recovery.sql
├── 15_backup.sql
├── 16_recovery.sql
├── 17_backup_management.sql
├── 18_disaster_recovery.sql
├── 19_database_security.sql
├── 20_monitoring_logging.sql
├── 21_database_scaling.sql
├── 22_database_partitioning.sql
├── 23_database_synchronization.sql
├── 24_scalability_replication.sql
│
└── README.md

Note: The filenames in this structure should be adjusted to match the actual files in the repository.

🚀 Getting Started

Requirements

PostgreSQL 18 or a compatible version

pgAdmin or another PostgreSQL client

Installation

Clone the repository:

git clone https://github.com/Alusmac/DataBase_library_books

Open the project in your SQL editor.

Create the database:

CREATE DATABASE library_db;

Connect to library_db.

Execute the SQL scripts in numerical order, starting with database creation and initial data insertion.

Important: Some scripts contain demonstration operations, configuration requirements, or destructive test scenarios. Read each script before executing it. Backup and recovery, WAL, and replication exercises may require additional PostgreSQL configuration or separate database instances.

🎯 Learning Objectives

This project demonstrates practical knowledge of:

Relational database design

SQL programming

PostgreSQL database administration

Data integrity and transaction management

Database security

Backup and recovery strategies

Query performance optimization

High availability and replication concepts



Database: PostgreSQL
Project: DataBase library books