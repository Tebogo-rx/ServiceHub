ServiceHub Entity RelationshipDiagram (ERD)

# Purpose
This document describes the database structure for the ServiceHub IT Support Ticketing System.
The databaseconsists of three main entities: User, Category, and Ticket. These entities store information about employees, support categories and reported IT problems.

## 1. User Entity

The User entity stores information about people who use the ServiceHub system.

| Field Name | Data Type | Key | Description |
|---|---|---|---|
| UserId | INT | Primary Key (PK) | Uniquely identifies each user. |
| FullName | VARCHAR(100) | | Stores the user's full name. |
| Email | VARCHAR(150) | | Stores the user's email address. |
| Role | VARCHAR(30) | | Identifies whether the user is an Employee, Technician or Admin. |

### User Entity Rules

- UserId must be unique for every user.
- FullName is required.
- Email is required and must be valid.
- Role must be one of the permitted user roles.

## 2. Category Entity

The Category entity stores the different types of IT problems that employees can report.

| Field Name | Data Type | Key | Description |
|---|---|---|---|
| CategoryId | INT | Primary Key (PK) | Uniquely identifies each category. |
| CategoryName | VARCHAR(50) | | Stores the category name. |

### Category Entity Rules

- CategoryId must be unique.
- CategoryName is required.
- Category names must not be duplicated.
- Categories should be selected from the available category list.

## 3. Ticket Entity

The Ticket entity stores the IT support requests submitted by employees.

| Field Name | Data Type | Key | Description |
|---|---|---|---|
| TicketId | INT | Primary Key (PK) | Uniquely identifies each ticket. |
| Title | VARCHAR(100) | | Stores a short title describing the problem. |
| Description | TEXT | | Stores detailed information about the problem. |
| UserId | INT | Foreign Key (FK) | Identifies the user who submitted the ticket. |
| CategoryId | INT | Foreign Key (FK) | Identifies the category assigned to the ticket. |
| Priority | VARCHAR(20) | | Stores the ticket priority. |
| Status | VARCHAR(20) | | Stores the current ticket status. |
| CreatedAt | DATETIME | | Records when the ticket was submitted. |

### Ticket Entity Rules

- TicketId must be unique.
- Title and Description are required.
- UserId must reference an existing user.
- CategoryId must reference an existing category.
- Priority must be Low, Medium, High or Critical.
- Status must be Open, In Progress, Resolved or Closed.
- CreatedAt records the date and time of submission.

## 4. Entity Relationships

### User and Ticket

- One user can submit many tickets.
- Each ticket belongs to one user.
- Relationship: One-to-Many (1:M).
- Foreign Key: Ticket.UserId references User.UserId.

### Category and Ticket

- One category can be assigned to many tickets.
- Each ticket belongs to one category.
- Relationship: One-to-Many (1:M).
- Foreign Key: Ticket.CategoryId references Category.CategoryId.

## 5. Relationship Summary

| Parent Entity | Child Entity | Relationship | Foreign Key |
|---|---|---|---|
| User | Ticket | One-to-Many (1:M) | Ticket.UserId |
| Category | Ticket | One-to-Many (1:M) | Ticket.CategoryId |

```mermaid
erDiagram
    USERS {
        INT UserId PK
        VARCHAR FullName
        VARCHAR Email
        VARCHAR Role
    }

    TICKETS {
        INT TicketId PK
        VARCHAR Title
        VARCHAR Description
        INT UserId FK
        INT CategoryId FK
        VARCHAR Priority
        VARCHAR Status
        DATETIME2 CreatedAt
    }

    CATEGORIES {
        INT CategoryId PK
        VARCHAR CategoryName
    }

    USERS ||--o{ TICKETS : submits

    CATEGORIES ||--o{ TICKETS : classifies
```