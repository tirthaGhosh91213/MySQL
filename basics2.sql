-- select * from users;
-- alter table users add column salary decimal(20,2);
-- alter table users drop isactive;
-- INSERT INTO users (name, email, dob, gender, salary) VALUES
-- ('Tirtha', 'tirtha@gmail.com', '2004-12-02', 'male', 45000),
-- ('Rahul', 'rahul@gmail.com', '2003-05-14', 'male', 52000),
-- ('Ananya', 'ananya@gmail.com', '2004-07-21', 'female', 48000),
-- ('Sourav', 'sourav@gmail.com', '2002-11-10', 'male', 61000),
-- ('Priya', 'priya@gmail.com', '2005-01-30', 'female', 39000),
-- ('Arijit', 'arijit@gmail.com', '2003-09-18', 'male', 55000),
-- ('Sneha', 'sneha@gmail.com', '2004-03-25', 'female', 47000),
-- ('Rohan', 'rohan@gmail.com', '2002-08-12', 'male', 68000),
-- ('Maya', 'maya@gmail.com', '2005-06-05', 'female', 42000),
-- ('Karan', 'karan@gmail.com', '2003-12-19', 'male', 59000);
-- select * from users where salary >=50000;
-- select * from users where dob <='2002-10-29';
-- select * from users where salary between 50000 and 60000;
-- select * from users where dob between '2002-10-20' and '2003-11-20';
-- select * from users where gender in('male' ,'female');
-- select * from users where salary >80000 and gender ='male' and dob between '2002-10-20' and '2003-11-20';
-- select * from users where salary>50000 order by dob asc limit 4;
-- update users set salary =60000 where id between 2 and 4;
-- update users set salary =salary+10000 where salary < 60000;
-- SET SQL_SAFE_UPDATES = 0;
-- select * from users ;
use mysqltirtha;
-- select min(salary) as min_Sal , max(salary) as max_sal from users;
-- select count(*) from users;
-- select sum(salary) as total from users group by gender;
-- select LOWER(name) AS lower, concat(name,'91213') as username  , length(name) as len , DAY(dob) as yob , now() as time from users;
-- select name,datediff(curdate(),dob) as days from users ;
-- select salary, floor(salary),round(salary),ceil(salary) from users;
-- select name , gender, if(gender='male' ,'yes','no') as is_male from users;
-- set autocommit = 0;
-- delete from users where id=3 and salary<70000;
-- rollback;
-- set autocommit =1;

-- alter table users add column referred_id int;
-- select * from users ;
-- create view virtual table based on the result of the select query 
-- create view rich_user as select * from users where salary >50000;
-- drop view rich_user;
-- select * from rich_user;
-- Indexes 

-- create index idx_gender on users(gender);
-- create index idex_gender_dob on users(gender,dob);
-- drop index idx_gender on users;
-- show indexes from users;

-- Subqueries 
-- select * from users where salary>(select avg(salary) from users);
-- select * from users where referred_id in (select id from users where salary>(select avg(salary) from users));
-- select name, salary , (select avg(salary) from users ) as avg_salary from users;
-- select * from users;

-- group by and having and rollup 
-- select gender , avg(salary) from users group by gender;
-- select gender , avg(salary) from users group by gender having avg(salary) >60000;
-- select gender , avg(salary) as 'avg_salary' , count(*) as 'count' from users where id<20 group by gender with rollup having avg(salary) <600000;

-- store Prosedure
DELIMITER $$

-- CREATE PROCEDURE insert_user(
--     IN p_name VARCHAR(100),
--     IN p_email VARCHAR(100),
--     IN p_dob DATE,
--     IN p_gender ENUM('male','female','other'),
--     IN p_salary DECIMAL(10,2),
--     IN p_referred_id INT
-- )
-- BEGIN

--     INSERT INTO users
--     (name, email, dob, gender, salary, referred_id)
--     VALUES
--     (p_name, p_email, p_dob, p_gender, p_salary, p_referred_id);

-- END $$

-- DELIMITER ;
-- CALL insert_user(
--     'Suman',
--     'suman@gmail.com',
--     '2004-05-10',
--     'male',
--     62000,
--     2
-- );
-- select * from users;
-- SHOW PROCEDURE STATUS
-- WHERE Db = 'mysqltirtha';
-- SHOW CREATE PROCEDURE insert_user; -- Procedure-এর definition দেখতে
-- DROP PROCEDURE IF EXISTS insert_user;

