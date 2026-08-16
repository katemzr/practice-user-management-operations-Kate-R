/*update users with username 'jdoe' to firstName 'Jane', lastName 'Doe'*/
UPDATE users SET firstName = 'Jane', lastName = 'Doe' 
WHERE username = 'jdoe';

/*update all users with the last name "Doe" to have the first name "Jane"*/
UPDATE users SET firstName = 'Jane' 
WHERE lastName = 'Doe';

/*delete row with username 'jdoe'*/
DELETE FROM users 
WHERE username = 'jdoe';

/*select user with first name Jane and last name Doe*/ 
SELECT firstName, lastName FROM users WHERE lastName = 'Doe';

/*select all columns from the table*/
SELECT*FROM users;

/*retrieve all users with the last name "Doe" and the first name "Jane"*/
SELECT*FROM users WHERE lastName = 'doe' AND firstName = 'Jane';

/*retrieve all users with the last name "Doe" or the first name "John"*/
SELECT * FROM users WHERE lastName = 'Doe' OR firstName = 'John';

/*retrieve all users with the last name "Doe" but not the first name "John"*/
SELECT * FROM users WHERE lastName = 'Doe' AND NOT firstName = 'John';

/*retrieve all users with the last name "Doe" 
and either the first name "John" or "Jane"*/
SELECT * FROM users WHERE lastName = 'Doe' 
AND (firstName = 'John' OR firstName = 'Jane');

/* retrieve the first name and last name of all users,
calling the first name "First" and the last name "Last"*/
SELECT firstName AS First, lastName AS Last 
FROM users;

/*retrieve usernames and age in 10 years*/
SELECT username, age + 10 AS ageIn10Years FROM users;

/*retrieve the first name and last name of all users, 
and combine them into a single column called "fullName"*/
SELECT concat(firstName, ' ', lastName) AS fullName FROM users;

/*retrieve all users and sort them by age in descending order*/
SELECT * FROM users ORDER BY age DESC;

/*retrieve all users and sort them by last name in ascending order 
and then by first name in ascending order*/
SELECT * FROM users ORDER BY lastName ASC, firstName ASC;

/*retrieve the first 5 users in the table*/
SELECT * FROM users LIMIT 5;

/*retrieve the next 5 users in the table starting from the 6th user*/
SELECT * FROM users LIMIT 5 OFFSET 5;

/*retrieve the next 10 users in the table starting from the 11TH user 
and sorted by last name in ascending order*/
SELECT * FROM users ORDER BY lastName ASC LIMIT 10 OFFSET 10;
