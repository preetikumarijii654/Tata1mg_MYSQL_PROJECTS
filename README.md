# Tata1mg_MYSQL_PROJECTS

Tata 1mg Healthcare & E-Pharmacy Data Analysis (MySQL)


📌 Project Overview

This project analyzes operational, sales, and diagnostic lab booking data for Tata 1mg using MySQL. The goal is to evaluate order fulfillment performance, delivery SLA efficiency, seasonal medicine demand, and diagnostic test trends across different cities and regions.

🗂️ Database Schema & Tables Used

The analysis is performed on the tata1mg_db database containing the following core tables:
• cities – City names and geographical regions
• customers – Customer demographics and city mapping
• orders & order_items – Order timestamps, status, delivery types (Express), and product-level revenue
• products – Medicine categories (e.g., Fever & Cold) and pricing
• lab_bookings, lab_tests & phlebotomists – Diagnostic test bookings, categories (Fever Panel), and assigned phlebotomists

🔍 Business Questions Solved

1. Overall Performance KPIs (Oct 2026): Calculated total orders, successfully delivered orders, total revenue, and Average Order Value (AOV).
2. Top 10 Cities by Order Volume: Identified the top 10 revenue-generating cities along with their percentage share of total orders.
3. Express Delivery SLA Analysis: Measured the percentage of Express orders delivered after the 60-minute benchmark across each city to spot logistics bottlenecks.
4. YoY Seasonal Demand Comparison: Compared Fever & Cold category sales between Sep–Oct 2025 and Sep–Oct 2026 across regions to track Year-over-Year (YoY) growth.
5. Weekly Lab Booking Spike Detection: Tracked weekly Fever Panel test bookings per city since August 2026 and flagged weeks with a >50% week-over-week surge.

🛠️ SQL Skills & Concepts Demonstrated

• Multi-Table Joins: INNER JOIN across 3–5 normalized tables (USING and ON clauses)
• Common Table Expressions (CTEs): Modularized complex logic (WITH clauses) for readable YoY and SLA calculations
• Window Functions: Used LAG() with PARTITION BY to compute week-over-week booking growth
• Date & Time Functions: YEAR(), MONTH(), YEARWEEK(), and TIMESTAMPDIFF() for delivery time and cohort tracking
• Conditional Logic & Aggregations: CASE WHEN, GROUP BY, HAVING, SUM(), COUNT(), and ROUND()
