-- Creating a database 
CREATE DATABASE pkl;
-- use the database
USE pkl;
-- creating tables
CREATE TABLE Kabaddi_players (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100) NOT NULL,
    team_name VARCHAR(100),
    position VARCHAR(50),
    age INT,
    nationality VARCHAR(50)
);

CREATE TABLE each_Team_headcoach (
    coach_id INT PRIMARY KEY AUTO_INCREMENT,
    coach_name VARCHAR(100) NOT NULL,
    team_name VARCHAR(100) UNIQUE NOT NULL,
    experience_years INT
);

CREATE TABLE season_wise_winners_and_runners (
    season_id INT PRIMARY KEY AUTO_INCREMENT,
    season_year INT NOT NULL,
    winner_team VARCHAR(100) NOT NULL,
    runner_team VARCHAR(100) NOT NULL
);

CREATE TABLE season_wise_MVPs (
    mvp_id INT PRIMARY KEY AUTO_INCREMENT,
    season_year INT NOT NULL,
    player_id INT,
    FOREIGN KEY (player_id) REFERENCES Kabaddi_players(player_id)
);

CREATE TABLE Top_defenders (
    defender_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    tackle_points INT,
    season_year INT,
    FOREIGN KEY (player_id) REFERENCES Kabaddi_players(player_id)
);

CREATE TABLE Top_raiders (
    raider_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    raid_points INT,
    season_year INT,
    FOREIGN KEY (player_id) REFERENCES Kabaddi_players(player_id)
);

CREATE TABLE Top_all_rounders (
    allrounder_id INT PRIMARY KEY AUTO_INCREMENT,
    player_id INT,
    total_points INT,
    season_year INT,
    FOREIGN KEY (player_id) REFERENCES Kabaddi_players(player_id)
);
-- entering data 
INSERT INTO Kabaddi_players (player_name, team_name, position, age, nationality) VALUES
('Pardeep Narwal', 'Patna Pirates', 'Raider', 26, 'India'),
('Manjeet Chhillar', 'Tamil Thalaivas', 'All-Rounder', 37, 'India'),
('Fazel Atrachali', 'U Mumba', 'Defender', 32, 'Iran'),
('Rahul Chaudhari', 'Tamil Thalaivas', 'Raider', 29, 'India'),
('Sandeep Narwal', 'Dabang Delhi', 'All-Rounder', 30, 'India'),
('Naveen Kumar', 'Dabang Delhi', 'Raider', 23, 'India'),
('Deepak Hooda', 'Jaipur Pink Panthers', 'All-Rounder', 29, 'India'),
('Surender Nada', 'Haryana Steelers', 'Defender', 35, 'India'),
('Ajay Thakur', 'Tamil Thalaivas', 'Raider', 37, 'India'),
('Siddharth Desai', 'Telugu Titans', 'Raider', 28, 'India');

INSERT INTO each_Team_headcoach (coach_name, team_name, experience_years) VALUES
('Ramakant Deokar', 'Patna Pirates', 12),
('Jasveer Singh', 'Tamil Thalaivas', 10),
('Subroto Bhattacharya', 'U Mumba', 15),
('Krishan Kumar Hooda', 'Dabang Delhi', 18),
('Balwan Singh', 'Jaipur Pink Panthers', 20),
('Rakesh Kumar', 'Haryana Steelers', 14),
('Manpreet Singh', 'Gujarat Giants', 16),
('Ashan Kumar', 'Puneri Paltan', 13);

INSERT INTO season_wise_winners_and_runners (season_year, winner_team, runner_team) VALUES
(2014, 'Jaipur Pink Panthers', 'U Mumba'),
(2015, 'U Mumba', 'Bengaluru Bulls'),
(2016, 'Patna Pirates', 'U Mumba'),
(2017, 'Patna Pirates', 'Gujarat Giants'),
(2018, 'Bengal Warriors', 'Dabang Delhi'),
(2019, 'Bengal Warriors', 'Dabang Delhi'),
(2020, 'Patna Pirates', 'Bengaluru Bulls'),
(2021, 'Dabang Delhi', 'Patna Pirates'),
(2022, 'Jaipur Pink Panthers', 'Puneri Paltan'),
(2023, 'Puneri Paltan', 'Haryana Steelers'),
(2024, 'Jaipur Pink Panthers', 'Patna Pirates');

INSERT INTO season_wise_MVPs (season_year, player_id) VALUES
(2014, 4),
(2015, 3),
(2016, 1),
(2017, 1),
(2018, 7),
(2019, 1),
(2020, 10),
(2021, 6),
(2022, 3),
(2023, 6),
(2024, 7);

INSERT INTO Top_defenders (player_id, tackle_points, season_year) VALUES
(3, 62, 2014),
(8, 55, 2015),
(3, 70, 2016),
(8, 73, 2017),
(5, 68, 2018),
(3, 82, 2019),
(5, 74, 2020),
(3, 79, 2021),
(5, 75, 2022),
(8, 78, 2023),
(3, 81, 2024);

INSERT INTO Top_raiders (player_id, raid_points, season_year) VALUES
(4, 180, 2014),
(9, 195, 2015),
(1, 210, 2016),
(1, 268, 2017),
(7, 250, 2018),
(1, 302, 2019),
(10, 260, 2020),
(6, 268, 2021),
(4, 210, 2022),
(6, 280, 2023),
(1, 295, 2024);

INSERT INTO Top_all_rounders (player_id, total_points, season_year) VALUES
(2, 120, 2014),
(7, 140, 2015),
(5, 160, 2016),
(2, 170, 2017),
(7, 175, 2018),
(2, 150, 2019),
(5, 165, 2020),
(5, 180, 2021),
(2, 120, 2022),
(5, 185, 2023),
(7, 190, 2024);

SHOW TABLES;
SELECT * FROM Kabaddi_players;
SELECT * FROM each_Team_headcoach;
SELECT * FROM season_wise_winners_and_runners;
SELECT * FROM season_wise_MVPs;
SELECT * FROM Top_defenders;
SELECT * FROM Top_raiders;
SELECT * FROM Top_all_rounders;


-- Arithematic and logical Operators
SELECT * FROM Top_defenders WHERE season_year > 2021;
SELECT * FROM Kabaddi_players WHERE age >= 15;
SELECT * FROM Kabaddi_players WHERE position = 'defender';
SELECT tackle_points,tackle_points*2 AS Doubled_TacklePoints FROM Top_defenders;
SELECT tackle_points,season_year FROM Top_defenders WHERE tackle_points>=50 AND season_year<=2015; 
SELECT * FROM Top_defenders WHERE tackle_points>=70 OR season_year =2016;

-- Not Operator
SELECT * FROM Top_defenders WHERE NOT season_year <=2016;

-- In Operator
SELECT * FROM Top_defenders WHERE season_year IN (2016,2017,2021);

-- Between Operator
SELECT * FROM Top_defenders WHERE season_year BETWEEN 2015 and 2016;

-- Like Operator (% represents o or more Characters)
SELECT * FROM Kabaddi_players WHERE player_name LIKE 'Sur%';
SELECT * FROM Kabaddi_players WHERE player_name LIKE 'S_rend_r N_d_';

-- Order by Operator
SELECT Season_year FROM Top_defenders ORDER BY Season_year ASC;
SELECT Season_year,tackle_points FROM Top_defenders ORDER BY tackle_points DESC;

-- Limit Operator
SELECT * FROM Kabaddi_players LIMIT 5;

-- Aggregate Functions
-- 1.Count(Counting the number of rows)
SELECT COUNT(*) FROM Kabaddi_players;

-- 2.max(display the max Output)
SELECT max(tackle_points) AS Highest_tackles FROM Top_defenders;

-- 3.min(display the min Output
SELECT min(raid_points) AS Highest_raidPoints FROM Top_raiders;

-- 4.avg(display the average)
SELECT avg(raid_points) AS Avearge_RaidPoints FROM Top_raiders;

-- 5.Sum(display Sum of selected column data)
SELECT sum(raid_points) AS Total_raidPoints FROM Top_raiders;

