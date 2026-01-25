# 🎓 Mentor Performance SQL Analysis
![Background Image](https://github.com/MadhurDwivedi/Mentor_Performance_SQL_Analysis/blob/main/Background%20Image.png)
## 📌 Project Objective

The objective of this project is to analyze mentor and learner performance using SQL by evaluating user submissions, accuracy, consistency, and scoring trends over time.

This project focuses on understanding user engagement, daily and weekly performance patterns, and identifying top performers based on correct and incorrect submissions. The analysis simulates a real-world learning / mentorship platform where performance tracking and ranking are critical for decision-making.

---

## 🗂️ Dataset Used
- The dataset is stored and managed within the database.
- It captures user-level submission activity including:
  - User identifiers
  - Question attempts
  - Points earned
  - Submission timestamps
  - Usernames
- Data is analyzed using SQL queries to derive performance metrics and rankings.
- 🔗 Dataset Link: <a href="https://github.com/MadhurDwivedi/Mentor_Performance_SQL_Analysis/tree/main/Dataset">Dataset</a>

---

## ❓ Business Questions & Tasks (KPIs)
- List all distinct users along with:
  - Total submissions
  - Total points earned
- Calculate the daily average points scored by each user.
- Identify the top 3 users per day based on the highest number of correct submissions.
- Find the top 5 users with the highest number of incorrect submissions.
- Determine the top 10 performers for each week based on total points earned.

---

## ⚙️ Process
- Designed the database table structure using SQL DDL commands.
- Stored user submission data with timestamp-based tracking.
- Executed analytical queries using:
  - Aggregations
  - Group By
  - Date and time-based filtering
- Calculated user-level and time-based performance metrics.
- Ranked users daily and weekly to identify top performers.
- Generated performance summaries to support mentor evaluation and learner progress tracking.

---

## ⚙️ Tech Stack
| Component | Technology |
|----------|------------|
| Database | PostgreSQL / MySQL |
| Query Language | SQL |
| Data Modeling | Relational Table Design |
| Data Analysis | Aggregations, Group By |
| Time-Based Analysis | Date & Timestamp Functions |
| Performance Ranking | Analytical SQL Queries |
| Reporting | SQL-driven Performance Metrics |

---

## 🔍 Project Insights
- Time-based SQL analysis helps track user consistency and improvement.
- Daily and weekly rankings highlight top-performing learners.
- Identifying incorrect submissions helps assess learning gaps.
- Aggregation-based metrics provide clear performance comparisons.
- SQL is highly effective for performance tracking in mentorship platforms.
- Such analysis can guide reward systems, mentoring focus, and curriculum improvements.

---

## ✅ Final Conclusion
This project demonstrates how SQL can be effectively used to analyze user performance and engagement in a mentorship or learning platform.

By leveraging aggregations, ranking logic, and time-based analysis, the system delivers meaningful insights into learner behavior and mentor effectiveness. This approach is highly applicable to ed-tech platforms, coding practice portals, and online learning systems where performance monitoring and data-driven decisions are essential.

