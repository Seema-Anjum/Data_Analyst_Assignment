
Data Analytics & Management Systems Project
📋 Project Overview
This repository contains a comprehensive suite of data solutions covering SQL Database Management, Spreadsheet Engineering, and Python Programming. The goal is to extract actionable insights from Hotel and Clinic operational data.

🏛 Section 1: SQL Proficiency
A. Hotel Management System
Queries focused on user behavior and billing trends for the year 2021.

Last Booking Tracker: Retrieves the most recent room_no for every user.

Monthly Financials: Extracts total billing for November 2021 and high-value bills (>1000) for October 2021.

Item Performance: Identifies the "Best Seller" and "Least Ordered" items per month using RANK() window functions.

Customer Tiering: Identifies customers with the second-highest bill value each month.

B. Clinic Management System
Operational and profitability analysis.

Channel Revenue: Summarizes income by sales_channel (e.g., Online, In-Person).

Profitability Dashboard: A month-wise report calculating Revenue - Expense and labeling months as 'Profitable' or 'Not-Profitable'.

Geographic Performance: Identifies top-performing clinics by City and the "second least" profitable clinics by State.

📊 Section 2: Spreadsheet Proficiency
1. Data Integration (INDEX-MATCH)
=IFERROR(INDEX(ticket!$B:$B,MATCH(A2,ticket!$E:$E,0)),"")

3. Operational Time Analysis
Analysis of "Instant Resolution" tickets using helper columns:

Same Day Logic: =INT(created_at) = INT(closed_at)

Same Hour Logic: =HOUR(created_at) = HOUR(closed_at)


 Section 3: Python Proficiency
1. Human-Readable Time Converter
A utility function that takes an integer (minutes) and converts it into a formatted string.

Logic: Uses floor division (//) for hours and modulo (%) for remaining minutes.

Example: 130 → "2 hrs 10 minutes"

2. String Duplicate Remover
A loop-based algorithm to clean strings while preserving the original character order.

Logic: Iterates through the string and appends characters to a "unique" collector only if they haven't been previously encountered.
