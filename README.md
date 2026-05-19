# Supply Chain Finance Management using SQL
# Overview

Case study based on AtliQ Technologies (hardware manufacturing).

Focus on sales channels, financial model, and profitability analysis.

SQL database created to manage customer, product, sales, cost, and deduction data.

Enables data-driven decisions for pricing, forecasting, and market expansion.

# Features

Multi-channel sales coverage: Retailers, Direct Sales, Distributors.

Financial breakdown: Gross Price → Pre-Invoice Deductions → Post-Invoice Deductions → Net Sales → COGS → Gross Margin.

Database schema with dimension and fact tables for structured analytics.

Supports trend analysis, customer segmentation, product performance, and cost analysis.

Advanced SQL operations for forecast accuracy, channel performance, and profitability insights.

# Database Schema
Core tables include:

dim_customer → Customer demographics & channels

dim_product → Product categories, segments, and variants

fact_sales_monthly → Monthly sales transactions

fact_forecast_monthly → Forecasted sales quantities

fact_gross_price → Product pricing per fiscal year

fact_manufacturing_cost → Manufacturing cost details

fact_freight_cost → Freight and other cost percentages

fact_pre_invoice_deductions → Annual discounts

fact_post_invoice_deductions → Promotions, placement fees, rebates

# Setup
Create database: SupplyChainFinanceManagement.

Define all dimension and fact tables with primary/foreign keys.

Insert sample records for customers, products, sales, costs, and deductions.

Use provided datasets to validate schema and relationships.

# Business Value
Optimized pricing strategy through deduction analysis.

Improved forecast accuracy for inventory planning.

Profitability insights via Gross Margin calculations.

Market expansion opportunities identified through regional cost variations.

Customer loyalty tracking with rebates and incentives.

# Future Scope
Enhance forecasting models with machine learning.

Build reporting dashboards (Power BI / Tableau).

Implement stored procedures for automation.

Optimize logistics and reduce costs for higher margins.

# Author
Priyanka Mathur  

Project developed to demonstrate SQL applications in finance and supply chain analytics
