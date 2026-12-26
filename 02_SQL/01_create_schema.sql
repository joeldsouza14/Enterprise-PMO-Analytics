-- Enterprise PMO Analytics | MySQL / MariaDB
-- Run once to initialise a new database. Do not rerun on existing tables.
CREATE DATABASE IF NOT EXISTS enterprise_pmo;
USE enterprise_pmo;

CREATE TABLE projects (
    Project_ID VARCHAR(10) PRIMARY KEY,
    Project_Name VARCHAR(150),
    Client VARCHAR(100),
    Industry VARCHAR(50),
    Project_Manager VARCHAR(100),
    Delivery_Model VARCHAR(30),
    Start_Date DATE,
    Planned_End_Date DATE,
    Forecast_End_Date DATE,
    Actual_End_Date DATE,
    Status VARCHAR(30),
    RAG_Status VARCHAR(10),
    Completion_Pct DECIMAL(5,4)
);

CREATE TABLE financials (
    Project_ID VARCHAR(10),
    `Month` DATE,
    Budget_Cost_EUR DECIMAL(12,2),
    Actual_Cost_EUR DECIMAL(12,2),
    Forecast_Cost_EUR DECIMAL(12,2),
    Actual_Revenue_EUR DECIMAL(12,2),
    PRIMARY KEY (Project_ID, `Month`),
    FOREIGN KEY (Project_ID) REFERENCES projects(Project_ID)
);

CREATE TABLE resources (
    Project_ID VARCHAR(10),
    `Month` DATE,
    Allocated_Staff INT,
    Available_Hours INT,
    Worked_Hours INT,
    Billable_Hours INT,
    PRIMARY KEY (Project_ID, `Month`),
    FOREIGN KEY (Project_ID) REFERENCES projects(Project_ID)
);

CREATE TABLE milestones (
    Milestone_ID VARCHAR(10) PRIMARY KEY,
    Project_ID VARCHAR(10),
    Milestone_Name VARCHAR(100),
    Planned_Date DATE,
    Actual_Date DATE,
    Status VARCHAR(30),
    FOREIGN KEY (Project_ID) REFERENCES projects(Project_ID)
);

CREATE TABLE risks (
    Risk_ID VARCHAR(10) PRIMARY KEY,
    Project_ID VARCHAR(10),
    Risk_Category VARCHAR(50),
    Risk_Description VARCHAR(255),
    Probability INT,
    Impact INT,
    Risk_Status VARCHAR(30),
    Mitigation_Action VARCHAR(255),
    Owner VARCHAR(100),
    Target_Date DATE,
    FOREIGN KEY (Project_ID) REFERENCES projects(Project_ID)
);
