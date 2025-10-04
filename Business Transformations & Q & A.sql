/* Business Transformations & Q & A */

-- 1- List all distinct users and their status (return user_name, total_submissions, points earned).

SELECT 
	username,
	COUNT(id) as total_submissions,
	SUM(points) as points_earned 
FROM user_submissions
GROUP BY username
ORDER BY username, total_submissions desc;

-- 2- Calculate the daily average points for each user.

SELECT 
	TO_CHAR(submitted_at, 'DD-MM') as day,
	username,
	AVG(points) as daily_avg_points
FROM user_submissions
GROUP BY 1, 2
ORDER BY username;

-- 3- Find the top 3 users with the most correct submissions for each day.

WITH daily_submissions
AS
(
SELECT 
	TO_CHAR(submitted_at, 'DD-MM') as daily,
	username,
	SUM(CASE
	WHEN points > 0 THEN 1 ELSE 0
	END) as correct_submissions
FROM user_submissions
GROUP BY 1, 2
),
users_rank
AS
(
SELECT 
	daily, 
	username, 
	correct_submissions,
	DENSE_RANK() OVER(PARTITION BY daily ORDER BY correct_submissions desc) as rank
FROM daily_submissions
)
SELECT daily, username, correct_submissions FROM users_rank
WHERE rank <= 3;

-- 4- Find the top 5 users with the highest number of incorrect submissions.

SELECT 
	username,
	SUM(CASE
	    WHEN points < 0 THEN 1 ELSE 0	
	END) as incorrect_submissions,
	SUM(CASE 
		WHEN points > 0 THEN 1 ELSE 0
	END) as correct_submissions,
	SUM(CASE
	    WHEN points < 0 THEN points ELSE points	
	END) as incorrect_submissions_points,
	SUM(CASE 
		WHEN points > 0 THEN points ELSE 0
	END) as correct_submissions_points_earned,
	SUM(points) as points_earned
FROM user_submissions
GROUP BY 1
ORDER BY incorrect_submissions desc
LIMIT 5;

-- 5- Find the top 10 performers for each week.

SELECT * FROM 
(
	SELECT 
		EXTRACT(WEEK FROM submitted_at) as week_no,
		username,
		SUM(points) as total_points_earned,
		DENSE_RANK() OVER(PARTITION BY EXTRACT(WEEK FROM submitted_at) ORDER BY SUM(points) desc) as rank
	FROM user_submissions
	GROUP BY 1, 2
	ORDER BY week_no, total_points_earned desc
)
WHERE rank <= 10;