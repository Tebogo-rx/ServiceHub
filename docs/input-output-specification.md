# ServiceHub Input and Output Specification

## 1. Purpose

This document defines the information ServiceHub accepts from users and the information the system displays in response.

## 2. Ticket Input Fields

| Field | Data Type | Required | Validation Rule |
|---|---|---|---|
| Title | VARCHAR(100) | Yes | Must not be empty; maximum 100 characters. |
| Description | TEXT | Yes | Must not be empty. |
| CategoryId | INT | Yes | Must reference an existing category. |
| Priority | VARCHAR(20) | Yes | Must be Low, Medium, High or Critical. |
| Status | VARCHAR(20) | Yes | Must be Open, In Progress, Resolved or Closed. |

## 3. System-Generated Fields

| Field | Data Type | Purpose |
|---|---|---|
| TicketId | INT | Uniquely identifies each ticket. |
| UserId | INT | Identifies the employee submitting the ticket. |
| CreatedAt | DATETIME | Records when the ticket was created. |

## 4. Expected Output

- A confirmation message when a ticket is successfully submitted.
- A unique ticket ID.
- The current ticket status.
- A clear validation message when required information is missing.

## 5. Validation and Feedback Messages

| Validation Condition | System Response |
|---|---|
| Title is missing | Please enter a ticket title. |
| Description is missing | Please describe the problem. |
| Category is missing | Please select a category. |
| Priority is invalid | Please select a valid priority. |
| Status is invalid | Please select a valid status. |
| Ticket is successfully submitted | Your ticket has been submitted successfully. |

## 6. Validation Behaviour

- The system must check required fields before saving a ticket.
- Invalid submissions must not be saved.
- The system must display clear messages explaining what needs to be corrected.
- A successful submission must generate a unique TicketId.