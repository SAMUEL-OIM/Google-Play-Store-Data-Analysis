

# 📊 Google Play Store Data Analysis

## 📌 Project Description

This project presents a comprehensive analysis of the **Google Play Store applications dataset** alongside **user review sentiment data** using **MySQL**.
The goal is to clean raw datasets, structure them into relational tables, and extract actionable insights that support **data-driven decision-making for app developers and stakeholders**.

The analysis focuses on understanding:

* App performance across categories
* User engagement through ratings and reviews
* The relationship between user sentiment and app categories
* Opportunities for optimization and growth

---

## 📂 Datasets

Two datasets were used in this project:

###  Google Play Store Apps Dataset

Contains metadata about mobile applications available on the Google Play Store, including:

* App name
* Category
* Rating
* Number of reviews
* Install count
* App type (Free or Paid)
* Price
* Android version compatibility

---

###  Google Play Store User Reviews Dataset

Contains translated user reviews with sentiment analysis attributes:

* Review text
* Sentiment classification (Positive, Neutral, Negative)
* Sentiment polarity
* Sentiment subjectivity

---

## 🛠️ Tools & Technologies

* **Database:** MySQL 8.0
* **Query Language:** SQL
* **Data Format:** CSV
* **Environment:** Local MySQL Server

---

## 🗄️ Database Design

### Table: `Google_playstore`

Stores app-level metadata such as ratings, installs, and categories.

### Table: `Google_playstore_Reviews`

Stores user reviews and sentiment metrics linked to each app.

To ensure data integrity and efficient analysis, **cleaned duplicate-free tables** were created:

* `clone_gp`
* `clone_gpr`

These tables served as the primary working datasets for all analyses.

---

## Data Import & Preparation

* Data was loaded using `LOAD DATA INFILE`
* Header rows were ignored
* Proper handling of text-enclosed fields was applied
* Duplicate records were removed using `SELECT DISTINCT`

---

## 🧹 Data Cleaning Process

Several data quality issues were addressed:

* Replaced `"NaN"` ratings with `0` to enable numeric analysis
* Converted column data types:

  * `Rating` → `FLOAT`
  * `Reviews` → `INT`
  * `Sentiment_Polarity` → `FLOAT`
* Standardized truncated numeric values (e.g., `"3.0M"` → `3000000`)
* Removed invalid sentiment polarity records
* Ensured relational consistency between app and review tables

---

## 📈 Exploratory Data Analysis

### 1️ Dataset Overview

* Counted total **unique applications**
* Identified total **unique app categories**

---

### App Category Distribution

* Analyzed the number of apps per category
* Identified categories with the highest app concentration

---

### 3️ Top-Rated Free Applications

* Filtered free apps
* Ranked apps based on user ratings

---

###  Average Rating by Category

* Computed and ranked average ratings per app category
* Identified categories with consistently high user satisfaction

---

### Most Reviewed Applications

* Identified apps with the highest number of user reviews
* Used review count as a proxy for user engagement

---

###  Sentiment Polarity Analysis

* Calculated average sentiment polarity for each app category
* Linked user sentiment to app categories using joins

---

###  Sentiment Distribution Across Categories

* Counted positive, neutral, and negative reviews per category
* Identified categories with high negative sentiment concentrations

---

## 📊 Key Insights

* High-rated categories generally exhibit more positive sentiment polarity
* Some apps show high engagement (many reviews) but lower ratings, indicating usability or performance issues
* Free apps dominate user engagement and review volume
* Sentiment analysis provides deeper context beyond numerical ratings

---

## ✅ Recommendations

###  Prioritize High-Performing Categories

Categories with **high average ratings and positive sentiment polarity** represent strong market opportunities.
Developers should:

* Invest in feature improvements
* Increase marketing efforts
* Maintain consistent update cycles

---

### Address Issues in High-Engagement, Low-Rating Apps

Apps with many reviews but poor ratings suggest dissatisfaction among a large user base.
Recommended actions include:

* Analyzing recurring complaints in negative reviews
* Improving UX/UI and performance stability

---

###  Leverage Free Apps for Growth

High-rated free apps attract more users and engagement.
Developers can:

* Introduce premium features
* Optimize in-app monetization strategies
* Use free apps as entry points for user acquisition

---

###  Use Sentiment Metrics to Guide Updates

Tracking sentiment polarity before and after updates helps:

* Measure user response
* Identify release success
* Detect emerging issues early

---

###  Improve Data Quality Practices

The presence of inconsistent values highlights the need for:

* Standardized data validation pipelines
* Automated preprocessing before analysis

---

## 🚀 How to Run the Project

1. Install **MySQL Server 8.0**
2. Place the CSV files in:

   ```
   C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\
   ```
3. Execute the SQL script in this order:

   * Table creation
   * Data loading
   * Data cleaning
   * Analysis queries

---

## 👤 Author

**Olusesan Samuel**
 Data Analyst
