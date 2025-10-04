/* Table Creation & Data Importation */

CREATE TABLE user_submissions (
	id SERIAL PRIMARY KEY,
	user_id BIGINT,
	question_id INT,
	points INT,
	submitted_at TIMESTAMP WITH TIME ZONE,
	username VARCHAR(50)
); 

SELECT * FROM user_submissions;