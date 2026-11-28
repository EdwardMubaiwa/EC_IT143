/********************************************************************************
NAME:    Edward Mubaiwa
PURPOSE: 5.2 My Communities Analysis - Create Answers
COMMUNITY: Tourism
DATABASE: MyCommunitiesDB

MODIFICATION LOG:
Ver      Date        Author              Description
-----   ----------   ----------------   ------------------------------------------
1.0     11/28/2026  Edward Mubaiwa      Created Tourism question and answer script
                                      for EC IT143 Final Project.

RUNTIME:
5minutes 30seconds

NOTES:
This script contains four Tourism community questions and their corresponding
SQL queries and answers. The queries analyze tourism package bookings,
departure capacity, booking revenue, and payments by package destination country.
The script uses existing tables in MyCommunitiesDB.
********************************************************************************/

USE MyCommunitiesDB;
GO


/*====================================================
  QUESTION 5
  Which tourism packages attract the most bookings,
  and how many travellers are booked for each package?

  Original author:Edward Mubaiwa
  Stakeholder: Tourism product manager
====================================================*/

SELECT
    p.package_name AS PackageName,
    COUNT(b.id) AS TotalBookings,
    ISNULL(SUM(b.party_size), 0) AS TotalTravellers
FROM dbo.packages AS p
LEFT JOIN dbo.departures AS d
    ON p.id = d.package_id
LEFT JOIN dbo.bookings AS b
    ON d.id = b.departure_id
GROUP BY
    p.id,
    p.package_name
ORDER BY
    TotalBookings DESC,
    TotalTravellers DESC;
GO



/*====================================================
  QUESTION 6

  Looking at the bookings for each departure,
  which trips came closest to selling out?

  Original author: Eduard Ovcharenko
  Stakeholder: Tour operations manager
====================================================*/

SELECT
    p.package_name AS PackageName,
    d.departure_no AS DepartureNumber,
    d.depart_on AS DepartureDate,
    d.capacity AS TotalCapacity,
    ISNULL(SUM(b.party_size), 0) AS BookedPlaces,
    d.capacity - ISNULL(SUM(b.party_size), 0)
        AS PlacesRemaining
FROM dbo.departures AS d
INNER JOIN dbo.packages AS p
    ON d.package_id = p.id
LEFT JOIN dbo.bookings AS b
    ON d.id = b.departure_id
GROUP BY
    p.package_name,
    d.departure_no,
    d.depart_on,
    d.capacity
ORDER BY
    PlacesRemaining ASC;
GO


/*====================================================
  QUESTION 7
  Which tourism packages generate the highest booking
  revenue, and what is the total value of their bookings?

  Original author: Edward Mubaiwa
  Stakeholder: Tourism sales manager
====================================================*/

SELECT
    p.package_name AS PackageName,
    COUNT(b.id) AS TotalBookings,
    ISNULL(SUM(b.total_price), 0) AS TotalRevenue
FROM dbo.packages AS p
LEFT JOIN dbo.departures AS d
    ON p.id = d.package_id
LEFT JOIN dbo.bookings AS b
    ON d.id = b.departure_id
GROUP BY
    p.id,
    p.package_name
ORDER BY
    TotalRevenue DESC;
GO


/*====================================================
  QUESTION 8
  Which countries have the highest amount of recorded
  customer payments, and how much has been paid for
  packages in each country?

  Original author: Edward Mubaiwa
  Stakeholder: Finance manager

  Note: Country represents the package destination,
  not the customer's country.
====================================================*/

SELECT
    p.country AS PackageDestination,
    COUNT(pay.id) AS NumberOfPayments,
    SUM(pay.amount) AS TotalPayments
FROM dbo.payments AS pay
INNER JOIN dbo.bookings AS b
    ON pay.booking_id = b.id
INNER JOIN dbo.departures AS d
    ON b.departure_id = d.id
INNER JOIN dbo.packages AS p
    ON d.package_id = p.id
GROUP BY
    p.country
ORDER BY
    TotalPayments DESC;
GO
