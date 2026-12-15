# ServiceHub Database Management Systems Comparison

## 1. Introduction

A Database Management System (DBMS) is software used to create, store, organise, manage and retrieve data.

This document compares three database types to determine which is most suitable for the ServiceHub IT Support Ticketing System.

## 2. DBMS Comparison

| Database Type | How It Stores Data | Example | Advantages | Disadvantages |
|---|---|---|---|---|
| Relational | Structured tables with rows and columns. | Microsoft SQL Server, MySQL | Supports relationships, primary keys, foreign keys and data integrity. | Requires a defined structure and schema. |
| Document | Flexible documents, commonly JSON-like structures. | MongoDB | Flexible structure and suitable for changing data formats. | Relationships and consistency across related documents may require additional handling. |
| Key-Value | Data stored as unique keys paired with values. | Redis | Fast data retrieval and simple storage structure. | Not ideal for complex relationships and relational queries. |

## 3. Recommended Database

The recommended database type for ServiceHub is a relational database.

### Reasons for Selection

- ServiceHub stores structured information about users, tickets and categories.
- Tickets must be linked to the users who submit them.
- Tickets must reference existing categories.
- Primary keys and foreign keys help maintain data integrity.
- Relational databases support queries that retrieve information across multiple tables.

## 4. Conclusion

A relational DBMS is the most suitable option for ServiceHub because the system depends on structured data and relationships between users, tickets and categories.