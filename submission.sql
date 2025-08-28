-- Your first clue: you know that the forum post was made in April 2048, and the author mentioned something about EmptyStack and their dad, who shares the same last name and is also an active participant in the forum.

Get the username of the person who made the post about EmptyStack in forum_posts.

-- Wanted to get familiar with forum posts

SELECT * FROM forum_posts;  

-- After getting familiar with forum_posts I needed narrow down by the April 2048 and content that mention EmptyStack and Dad

SELECT author FROM forum_posts WHERE date BETWEEN '2048-04-01' AND '2048-04-30' AND content LIKE '%EmptyStack%' AND content ILIKE '%dad%';         
--      author
-- ----------------
--  smart-money-44
-- (1 row)
-- Now I checked in empty_stack account for the above username


mainframe_override=# SELECT * FROM forum_accounts WHERE username = 'smart-money-44';
    username    | first_name | last_name
----------------+------------+-----------
 smart-money-44 | Brad       | Steele
(1 row)

-- Took that last name and got a list of anyone with the last name Steele

mainframe_override=# SELECT * FROM forum_accounts WHERE last_name = 'Steele';                
    username     | first_name | last_name
-----------------+------------+-----------
 sharp-engine-57 | Andrew     | Steele
 stinky-tofu-98  | Kevin      | Steele
 smart-money-44  | Brad       | Steele
(3 rows)

-- Used the names to find exactly who had an account. I could have just done Steele and compared visually but thought what if it was a situation where there were thousands of records and potential matches

SELECT * FROM emptystack_accounts WHERE last_name = 'Steele' AND first_name = 'Andrew' OR last_name = 'Steele' AND  first_name = 'Kevin' OR last_name = 'Steele' AND  first_name = 'Brad';
--     username    |  password   | first_name | last_name
-- ----------------+-------------+------------+-----------
--  triple-cart-38 | password456 | Andrew     | Steele
-- (1 row)

-- Used the keyword taxi to find messages mentioning taxi

SELECT * FROM emptystack_messages WHERE body ILIKE '%taxi%';
  id   |     from     |       to       |   subject    |                            body
-------+--------------+----------------+--------------+------------------------------------------------------------
 LidWj | your-boss-99 | triple-cart-38 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.
(1 row)

-- Needed to get familiar with emptystack_accounts

SELECT * FROM emptystack_accounts;

-- used the info from earlier to query against username

SELECT * FROM emptystack_accounts WHERE username = 'your-boss-99';
   username   |    password    | first_name | last_name
--------------+----------------+------------+-----------
 your-boss-99 | notagaincarter | Skylar     | Singer
(1 row)

-- used the same keyword as earlier to find code.

mainframe_override=# SELECT * FROM emptystack_projects WHERE code ILIKE '%taxi%';  
    id    | code
----------+------
 DczE0v2b | TAXI

 Amador Baggerly@ABaggerly MINGW64 ~/Desktop/coursework/block36/mainframe-override (main)
$ node mainframe.js
Username: triple-cart-38
Password: password456
Welcome, triple-cart-38!
Loading messages and projects...
Your data has been loaded to emptystack.sql. Have a nice day!

Amador Baggerly@ABaggerly MINGW64 ~/Desktop/coursework/block36/mainframe-override (main)
$ node mainframe -stop
WARNING: admin access required. Unauthorized access will be logged.
Username: your-boss-99
Password: notagaincarter
Welcome, your-boss-99.
Project ID: DczE0v2b
Initiating project shutdown sequence...
5...
4...
3...
2...
1...
Project shutdown complete.