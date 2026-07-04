# 🏥 Hospital Management Analytics Dashboard

## 📌 Project Overview

The **Hospital Management Analytics Dashboard** is an end-to-end Business Intelligence project developed using **MySQL** and **Power BI**. The objective of this project is to transform raw hospital operational and financial data into interactive dashboards that help hospital administrators, finance teams, and operational managers make data-driven decisions.

The project simulates a real-world Hospital Management System by using a **synthetic relational database** containing patient records, encounters, diagnoses, procedures, providers, facilities, prescriptions, insurance claims, and financial charges.

Instead of analyzing raw database tables, the dashboard provides meaningful KPIs, trends, demographic insights, and financial reports through interactive visualizations.

---

# 🎯 Project Objectives

The primary objectives of this project are:

- Develop a relational Hospital Management database using MySQL.
- Perform ETL (Extract, Transform, Load) using Power Query.
- Build a well-structured Power BI data model with relationships.
- Create reusable DAX measures for business KPIs.
- Design interactive dashboards for different business users.
- Provide operational, demographic, and financial insights.
- Demonstrate end-to-end Business Intelligence workflow.

---

# 🏥 Business Problem

Hospitals generate large volumes of data every day, including:

- Patient registrations
- Doctor consultations
- Medical encounters
- Diagnoses
- Procedures
- Prescriptions
- Billing records
- Insurance claims

Although this information is stored in databases, hospital management often struggles to obtain meaningful insights quickly. Traditional SQL reports or spreadsheets are time-consuming and difficult for non-technical users.

This project solves that problem by creating an interactive Power BI dashboard that converts raw hospital data into actionable business insights.

---

# 🛠️ Technology Stack

| Technology | Purpose |
|------------|---------|
| MySQL | Relational Database |
| SQL | Data Storage & Querying |
| Power BI Desktop | Dashboard Development |
| Power Query | Data Cleaning & Transformation |
| DAX | KPI Calculations |
| Data Modeling | Relationship Management |

---

# 🗂️ Database Structure

The project is based on a normalized relational database.

### Main Tables

- Patients
- Providers
- Facilities
- Encounters
- Diagnoses
- Procedures
- Prescriptions
- Charges
- Insurance Claims
- Insurance Providers
- Patient Contacts
- Medications

The tables are connected using Primary Keys and Foreign Keys to simulate a real Hospital Management System.

---

# 🔄 ETL Process

The data preparation process included:

- Importing data from MySQL
- Cleaning data using Power Query
- Removing unnecessary columns
- Correcting data types
- Validating relationships
- Creating a proper data model
- Loading cleaned data into Power BI

---

# 📊 Data Modeling

The dashboard follows a relational data model where tables are connected using:

- PatientID
- EncounterID
- ProviderID
- FacilityID
- ProcedureID
- ClaimID

Proper relationships enable cross-filtering between visuals and dynamic dashboard interactions.

---

# 📐 DAX Measures

The following reusable measures were created:

- Total Patients
- Total Encounters
- Total Revenue
- Total Providers
- Average Treatment Cost
- Total Prescriptions
- Total Claims
- Paid Claims
- Male Patients
- Female Patients
- Non-Binary Patients
- Average Charge

Creating measures instead of using raw columns improves report performance and ensures reusable business calculations.

---

# 📊 Dashboard Pages

The report consists of **three interactive dashboard pages**.

---

# 📍 Page 1 – Executive Dashboard

## Purpose

Provides a high-level overview of hospital performance for executives and administrators.

### KPIs

- Total Patients
- Total Encounters
- Total Revenue
- Total Providers
- Average Treatment Cost
- Total Prescriptions

### Visualizations

- Encounter Trend Over Time (Line Chart)
- Top Diagnoses (Bar Chart)
- Revenue by Facility (Column Chart)
- Patient Gender Distribution (Donut Chart)
- Encounter Type Distribution (Donut Chart)

### Slicers

- Encounter Date
- Facility
- Provider
- Gender
- Encounter Type

---

# 📍 Page 2 – Patient Details & Demographics

## Purpose

Provides demographic analysis and detailed patient records.

### KPIs

- Total Patients
- Male Patients
- Female Patients
- Non-Binary Patients

### Visualizations

- Patient Details Table

### Table Columns

- Patient ID
- Full Name
- Gender
- Date of Birth
- Blood Type

### Slicers

- Gender
- Blood Type
- Patient Name
- Date of Birth

---

# 📍 Page 3 – Financial Analytics

## Purpose

Provides financial insights related to revenue, billing, and insurance.

### KPIs

- Total Revenue
- Average Charge
- Total Claims
- Paid Claims

### Visualizations

- Revenue by Insurance Provider
- Average Charge by Procedure

### Financial Summary Table

Includes:

- Claim ID
- Insurance Provider
- CPT Code
- Charge Amount
- Amount Billed
- Amount Paid
- Status

### Slicers

- Insurance Provider
- CPT Code
- Claim ID

---

# 📈 Key Business Insights

This dashboard enables hospital management to:

- Monitor patient growth
- Track hospital revenue
- Analyze treatment costs
- Identify the most common diagnoses
- Compare insurance providers
- Analyze patient demographics
- Monitor hospital encounters
- Review financial transactions
- Improve operational decision-making

---

# 📊 Power BI Visualizations Used

- Card
- Line Chart
- Clustered Column Chart
- Clustered Bar Chart
- Donut Chart
- Table
- Slicers

Each visualization was selected based on the type of business question it answers.

---

# 📁 Project Workflow

```
Synthetic Dataset
        │
        ▼
MySQL Database
        │
        ▼
Power Query (ETL)
        │
        ▼
Data Modeling
        │
        ▼
DAX Measures
        │
        ▼
Power BI Dashboards
        │
        ▼
Business Insights
```

---

# 📸 Dashboard Preview

## Executive Dashboard

*(Insert Screenshot)*

---

## Patient Details Dashboard

*(Insert Screenshot)*

---

## Financial Analytics Dashboard

*(Insert Screenshot)*

---

# 🚀 Business Benefits

This solution helps hospitals to:

- Improve operational visibility
- Reduce manual reporting
- Monitor KPIs in real time
- Support data-driven decision making
- Analyze financial performance
- Improve patient management
- Enhance reporting efficiency

---

# 💡 Skills Demonstrated

- SQL
- MySQL Database Design
- Power BI
- Power Query
- DAX
- Data Modeling
- ETL
- Business Intelligence
- Data Visualization
- Dashboard Design
- Healthcare Analytics

---

# 📚 Future Enhancements

Potential improvements include:

- Real-time database connectivity
- Automatic scheduled refresh
- Bed occupancy analysis
- Doctor performance dashboard
- Predictive patient admission forecasting
- Machine Learning integration
- Power BI Service deployment
- Mobile dashboard optimization
