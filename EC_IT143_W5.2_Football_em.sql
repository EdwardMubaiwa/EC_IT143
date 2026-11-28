
/********************************************************************************
NAME:    Edward Mubaiwa
PURPOSE: 5.2 My Communities Analysis - Create Answers
COMMUNITY: Football
DATABASE: MyCommunitiesDB

MODIFICATION LOG:
Ver      Date        Author              Description
-----   ----------  ------------------  ------------------------------------------
1.0     11/28/2026  Edward Mubaiwa      Created Football question and answer script
                                      for EC IT143 Final Project.

RUNTIME:
4 minutes 15 seconds

NOTES:
This script contains four Football community questions and their corresponding
SQL queries and answers. The questions analyze team player rosters, player goals,
home and away team performance, and stadium match activity. Question 1 was
originally submitted by Chengetai Matika. The script uses existing tables
in MyCommunitiesDB.
********************************************************************************/

USE MyCommunitiesDB;
GO

/*====================================================
  QUESTION 1

  Which team has the highest number of players,
  and how many players are on that team?

  Original author: Chengetai Matika
  Stakeholder: Football club manager
====================================================*/

SELECT TOP (1) WITH TIES
    t.name AS TeamName,
    COUNT(p.id) AS PlayerCount
FROM dbo.teams AS t
LEFT JOIN dbo.players AS p
    ON t.id = p.team_id
GROUP BY
    t.id,
    t.name
ORDER BY
    COUNT(p.id) DESC;
GO


/*====================================================
  QUESTION 2

  Which players have scored the most goals, and which
  teams do they represent?

  Original author: Edward Mubaiwa
  Stakeholder: Head coach
====================================================*/

SELECT
    p.name AS PlayerName,
    t.name AS TeamName,
    COUNT(g.id) AS GoalsScored
FROM dbo.players AS p
INNER JOIN dbo.teams AS t
    ON p.team_id = t.id
LEFT JOIN dbo.goals AS g
    ON p.id = g.player_id
GROUP BY
    p.id,
    p.name,
    t.name
ORDER BY
    GoalsScored DESC,
    p.name;
GO


/*====================================================
  QUESTION 3

  Which teams score more goals when playing at home
  than when playing away?

  Original author: Edward Mubaiwa
  Stakeholder: League analyst
====================================================*/

WITH HomeGoals AS
(
    SELECT
        home_team_id AS TeamID,
        SUM(home_score) AS TotalHomeGoals
    FROM dbo.matches
    GROUP BY home_team_id
),
AwayGoals AS
(
    SELECT
        away_team_id AS TeamID,
        SUM(away_score) AS TotalAwayGoals
    FROM dbo.matches
    GROUP BY away_team_id
)
SELECT
    t.name AS TeamName,
    ISNULL(h.TotalHomeGoals, 0) AS HomeGoals,
    ISNULL(a.TotalAwayGoals, 0) AS AwayGoals
FROM dbo.teams AS t
LEFT JOIN HomeGoals AS h
    ON t.id = h.TeamID
LEFT JOIN AwayGoals AS a
    ON t.id = a.TeamID
WHERE
    ISNULL(h.TotalHomeGoals, 0) >
    ISNULL(a.TotalAwayGoals, 0)
ORDER BY
    HomeGoals DESC;
GO


/*====================================================
  QUESTION 4

  Which stadiums have hosted the greatest number of
  matches, and in which cities are they located?

  Original author: Edward Mubaiwa
  Stakeholder: Stadium operations manager
====================================================*/

SELECT
    s.name AS StadiumName,
    s.city AS City,
    COUNT(m.id) AS MatchesHosted
FROM dbo.stadiums AS s
LEFT JOIN dbo.matches AS m
    ON s.id = m.stadium_id
GROUP BY
    s.id,
    s.name,
    s.city
ORDER BY
    MatchesHosted DESC,
    s.name;
GO
