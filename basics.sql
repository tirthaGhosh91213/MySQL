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
update users set salary =salary+10000 where salary < 60000;
-- SET SQL_SAFE_UPDATES = 0;
select * from users ;

