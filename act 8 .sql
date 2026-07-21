-- Create Table
CREATE TABLE community_activities (
    activity_id INT PRIMARY KEY,
    activity_name VARCHAR(100),
    activity_type VARCHAR(50),
    participants INT,
    duration INT
);

-- Insert Data
INSERT INTO community_activities VALUES
(1,'Yoga Class','Health',25,60),
(2,'Art Workshop','Education',15,90),
(3,'Football Match','Sports',30,120),
(4,'Dance Class','Health',20,75),
(5,'Coding Camp','Education',18,180),
(6,'Basketball','Sports',22,90),
(7,'Music Club','Arts',16,60),
(8,'Painting','Arts',12,120);

-- Sort activities by name
SELECT *
FROM community_activities
ORDER BY activity_name;

-- Sort activities by participants (highest first)
SELECT *
FROM community_activities
ORDER BY participants DESC;

-- Show selected columns
SELECT activity_name, activity_type
FROM community_activities;

-- Filter activities with more than 20 participants
SELECT *
FROM community_activities
WHERE participants > 20;

-- Filter Health activities
SELECT *
FROM community_activities
WHERE activity_type = 'Health';

-- Group by activity type
SELECT activity_type, COUNT(*) AS total_activities
FROM community_activities
GROUP BY activity_type;

-- Total participants in each type
SELECT activity_type, SUM(participants) AS total_participants
FROM community_activities
GROUP BY activity_type;

-- Average duration by type
SELECT activity_type, AVG(duration) AS average_duration
FROM community_activities
GROUP BY activity_type;

-- HAVING clause
SELECT activity_type, COUNT(*) AS total_activities
FROM community_activities
GROUP BY activity_type
HAVING COUNT(*) > 1;

-- Combined aggregate query
SELECT
    activity_type,
    COUNT(*) AS total_activities,
    SUM(participants) AS total_participants,
    AVG(duration) AS average_duration
FROM community_activities
GROUP BY activity_type
HAVING AVG(duration) > 60
ORDER BY total_participants DESC;