			-- THE GOOGLE PLAYSTORE AND GOOGLE_PLAYSTORE_REVIEW
CREATE table Google_playstore(App TEXT, Category TEXT, Rating TEXT ,Reviews TEXT, Size TEXT,
					 Installs TEXT, Type TEXT, Price TEXT,  `Content Rating` TEXT, Genres TEXT, 
					 `Last Updated` TEXT, `Current ver` TEXT, `Android Ver` TEXT);
                     DESC google_playstore;
LOAD DATA INFILE "\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\googleplaystore.csv"
INTO TABLE mine.Google_playstore
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES; 

CREATE table Google_playstore_Reviews(App TEXT, Translated_Review TEXT, Sentiment TEXT, 
										Sentiment_Polarity TEXT, Sentiment_Subjectivity TEXT);
                     DESC Google_playstore_Reviews;
LOAD DATA INFILE "\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\googleplaystore_user_reviews.csv"
INTO TABLE mine.Google_playstore_Reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
## Creating a "DISTINCT" data records
SELECT * FROM google_playstore;
CREATE TABLE clone_gp AS SELECT DISTINCT * FROM google_playstore;

SELECT * FROM google_playstore_reviews;
CREATE TABLE clone_gpr AS SELECT DISTINCT * FROM google_playstore_reviews;

					## Provide the overview of dataset by how many total unique apps and categories in our dataset.
SELECT COUNT(DISTINCT(App)) AS App, COUNT(DISTINCT(Category)) AS Category
FROM clone_gp;

						## Retrieve the unique app categories and the count of apps in each category.
SELECT App, COUNT(App) AS PP_Frequency, Category, COUNT(Category) AS Category_Frequency
FROM clone_gp
GROUP BY App, Category
ORDER BY Category_Frequency DESC;

									## Identify the top-rated free apps.
DESC clone_gp;
-- I set the record "NaN" to Zero in the column "Rating" so as to set the data type to it correct format "FLOAT"
UPDATE clone_gp
SET Rating = 0
WHERE Rating = "NaN";
-- I corrected the column "Rating" datatype to "FLOAT" from "TEXT"
ALTER TABLE clone_gp
MODIFY Rating FLOAT;
-- Identify the top-rated free apps.
SELECT App, Rating, Type
FROM clone_gp
WHERE Type = "free"
GROUP BY App
ORDER BY Rating DESC;


										## Calculate the average rating for each app category.
SELECT Category, ROUND(AVG(Rating),2) AS AVG_Rating
FROM clone_gp
GROUP BY Category
ORDER BY AVG_Rating DESC;

									## Find the apps with the highest number of reviews.
-- To clean the truncated column "3.0M" Instead of "3,000,000"
UPDATE clone_gp
SET Reviews = 3000000
WHERE Reviews = "3.0M";
-- To change the datatype from "TEXT" to "INT"
ALTER TABLE clone_gp
MODIFY Reviews INT;
-- Find the apps with the highest number of reviews.
SELECT App, Reviews
FROM clone_gp
ORDER BY Reviews DESC;

						## Analyze the average sentiment polarity of user reviews for each app category.
-- Exclude apps without other viable records
DELETE FROM clone_gpr
WHERE Sentiment_Polarity = "nan";
-- Formatting the column datatype "TEXT" to "FLOAT"
ALTER TABLE clone_gpr
MODIFY Sentiment_Polarity FLOAT;

SELECT Category, ROUND(AVG(Sentiment_Polarity),2) AS Avg_Sentiment_Polarity
FROM clone_gpr as r
LEFT JOIN clone_gp as p
USING (App)
GROUP BY Category;

						## Provide the distribution of sentiments across different app categories
SELECT Category, SUM(CASE
						WHEN Sentiment = "Negative" THEN 1
					END) AS Negative_Count,
				 SUM(CASE
						WHEN Sentiment = "Positive" THEN 1
					END) AS Positive_Count,
                    SUM(CASE
						WHEN Sentiment = "Neutral" THEN 1
					END) AS Neutral_Count
FROM clone_gpr as r
LEFT JOIN clone_gp as p
USING (App)
GROUP BY Category;

SELECT  * FROM mine.clone_gpr;
SELECT  * FROM mine.clone_gp;

