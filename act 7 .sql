-- Create the table
CREATE TABLE marine_observations (
    id INT PRIMARY KEY,
    animal_name VARCHAR(100),
    animal_group VARCHAR(50),
    estimated_weight DECIMAL(10,2),
    depth DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO marine_observations VALUES
(1, 'Blue Whale', 'Mammal', 120000.00, 200),
(2, 'Shark', 'Fish', 800.00, 150),
(3, 'Dolphin', 'Mammal', 300.00, 100),
(4, 'Octopus', 'Mollusc', 25.00, 80),
(5, 'Sea Turtle', 'Reptile', 180.00, 60);

-- Find unique animal groups
SELECT DISTINCT animal_group
FROM marine_observations;

-- Count all observations
SELECT COUNT(*) AS total_observations
FROM marine_observations;

-- Total estimated weight
SELECT SUM(estimated_weight) AS total_estimated_weight
FROM marine_observations;

-- Average depth
SELECT AVG(depth) AS average_depth
FROM marine_observations;

-- Combine aggregate results
SELECT
    COUNT(*) AS total_observations,
    SUM(estimated_weight) AS total_estimated_weight,
    AVG(depth) AS average_depth
FROM marine_observations;