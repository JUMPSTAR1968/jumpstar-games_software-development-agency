# JUMPSTAR GAMES — Business Operations Management Database

A relational database system designed to support the development and business operations of JUMPSTAR GAMES, a conceptual video game and software development studio.

Developed by Jedidiah Lopez at CS105-4 under Information Management at CIIT College of Innovation and Integrated Technology.

## Project Overview

The database centralizes the company's development projects, personnel, professional roles, client relationships, and financial records. It supports efficient information management, secure database access, and annual business reporting.

## Core Features

- Research and Development
- Personnel Management
- Project Management
- Client Management
- Financial Management
- Annual Reporting
- Role-Based Access Control (RBAC)
- CRUD Operations

## Database Architecture

The system consists of eight relational tables:

| Table | Description |
|---|---|
| people | Personnel and collaborators |
| roles | Professional jobs and responsibilities |
| clients | Clients and development partners |
| projects | Development projects |
| project_types | Games, tools, and software |
| project_assignments | Personnel and project responsibilities |
| financial_categories | Revenue and expense classifications |
| financial_transactions | Financial records |

## Security and Access Control

The database implements five security roles:

- Administrator
- Project Manager
- Development Staff
- Business Staff
- Finance Officer

Each role receives specific database privileges based on its operational responsibilities, following the Principle of Least Privilege.

## Technologies Used

- SQL
- MariaDB
- XAMPP
- phpMyAdmin
- Adminer

## Installation

1. Install XAMPP.
2. Start Apache and MariaDB.
3. Import the database SQL file using phpMyAdmin.
4. Configure passwords in a local copy of the example security script.
5. Execute the configured security script as an authorized administrator.
6. Access the database through Adminer.
7. Execute the demonstration queries.

## Documentation

- Business Database Design Proposal
- Entity-Relationship Diagram
- Relational Database Schema
- Database Normalization
- Role-Based Access Control Matrix
- SQL Demonstration Guide
- Annual Business Operations Report

## Video Demonstration

Presentation: [https://drive.google.com/drive/folders/13kkIDfH8WkL6HnXBrVQFp5_wpg1_KwNd?usp=drive_link]

## Project Benefits

The proposed database provides a centralized, organized, and secure foundation for business operations, improving project management, financial visibility, operational efficiency, and managerial decision-making.

## Disclaimer

This project was developed for academic purposes. All sample personnel, clients, and financial records are fictional.
