create database library_system;
use library_system;

create table authors(
Author_ID int auto_increment primary key,
First_name varchar(50) not null,
Last_name varchar(50)not null,
Date_of_birth date,
Country varchar(50)
);

create table books (
Book_ID int auto_increment primary key,
Publishing_ID date,
Pages int ,
Publisher varchar(100),
Genre varchar(20),
language varchar(10),
Book_state varchar(50)
);

alter table books
add column title varchar(50);

create table members(
Member_ID int auto_increment primary key,
Registration_date date,
First_name varchar(50) not null,
Last_name varchar(50)not null,
Email_address varchar(50),
Phone_number varchar(20),
Membership_fee int,
Account_number varchar(10)
);


create table authors_books(
Book_ID int,
Author_ID int,
primary key (Book_ID,Author_ID),
foreign key (Book_ID) references Books(Book_ID),
foreign key (Author_ID) references Authors(Author_ID)
);

create table penalties(
Penalty_ID int auto_increment primary key,
Book_condition varchar(50),
Fee decimal(10,2),
Reason varchar(50),
Amount_settled decimal(10,2),
Penalty_date date,
foreign key (Member_ID) references members(Member_ID)
);

alter table penalties 
add column Book_ID int,
add column Loan_ID int ,
add foreign key (Book_ID) references books(Book_ID),
add foreign key (Loan_ID) references books_borrowed(Loan_ID);

drop table penalties;

create table penalties(
Penalty_ID int auto_increment primary key,
Book_condition varchar(50),
Fee decimal(10,2),
Reason varchar(50),
Amount_settled decimal(10,2),
Penalty_date date,
Member_ID int,
foreign key (Member_ID) references members(Member_ID)
);

create table books_borrowed(
Loan_ID ,
Member_ID int,
foreign key (Member_ID) references members(Member_ID),
Loan_date date,
Book_ID int,
foreign key (Book_ID) references books(Book_ID),
Returned_date date,
Returned_state varchar(10),
Due_date date
);

alter table books_borrowed
drop column Loan_ID;

alter table books_borrowed 
add column Loan_ID int auto_increment primary key;

alter table books_borrowed
add column Librarian_ID int,
add foreign key (Librarian_ID) references employees(Librarian_ID);

create table employees(
Librarian_ID int auto_increment primary key,
First_name varchar(50),
Last_name varchar (50),
Age int,
Email_address varchar (50),
Job_title varchar (50)
);

alter table employees
add column phone_number varchar(20);



show tables;

set global local_infile = 1;

use library_system;

truncate table authors;

LOAD DATA LOCAL infile 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/author.csv.csv'
into table authors
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 2 lines
(@dummy,First_name,Last_name,Date_of_birth,Country);

delete from authors where Country is null;

select * from authors;

alter table authors auto_increment = 1;

LOAD DATA LOCAL infile 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/author.csv.csv'
into table authors
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 2 lines
(@dummy,First_name,Last_name,Date_of_birth,Country);

delete from authors where Country is null;

select * from authors;

delete from authors where Author_ID >= 46;


describe members;

alter table members 
add column Date_of_birth date,
add column Country varchar(50),
add column Membership varchar(50);

delete table members;

alter table members  auto_increment =1;

LOAD DATA LOCAL INFILE 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/member.csv.csv'
INTO TABLE members
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(First_name, Last_name, Date_of_birth, Email_address, Phone_number, Account_number, Membership_fee, Registration_date, Country, Membership);

select * from members;

delete from members where member_ID <= 8;

select*from members;


LOAD DATA LOCAL INFILE 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/employee.csv.csv'
INTO TABLE employees
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(First_name, Last_name, Email_address, phone_number, Age, Job_title);

select * from employees;

select * from authors;

alter table authors
drop column title;

describe books;


LOAD DATA LOCAL INFILE 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/books.csv'
into table books
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 lines
(title, Publishing_ID, Pages, Publisher, Genre, Language, Book_state);

select * from books;

LOAD DATA LOCAL INFILE 'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/books_borrowed.csv.csv'
into table books_borrowed
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(Member_ID, Loan_date, Book_ID, Due_date, Returned_date, Returned_state);

select* from books_borrowed;

update books_borrowed set librarian_ID = 1 where Loan_ID = 1;

select * from books_borrowed;

update books_borrowed set librarian_ID = 2 where Loan_ID = 2;
update books_borrowed set librarian_ID = 3 where Loan_ID = 3;
update books_borrowed set librarian_ID = 4 where Loan_ID = 4;
update books_borrowed set librarian_ID = 1 where Loan_ID = 5;
update books_borrowed set librarian_ID = 2 where Loan_ID = 6;
update books_borrowed set librarian_ID = 3 where Loan_ID = 7;
update books_borrowed set librarian_ID = 4 where Loan_ID = 8;

select* from books_borrowed; 

LOAD DATA LOCAL infile  'C:/Users/Sallome/OneDrive - GISMA University of Applied Sciences GmbH/DATA BASES/penalties.csv.csv'
into table penalties
FIELDS TERMINATED BY ';'
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 lines
(Member_ID, Book_ID, Loan_ID, Fee, Reason, Amount_settled, Penalty_date, Book_condition);

select * from penalties;

select * from books;

select* from books_borrowed;

select *from authors;

select * from employees;

select* from members;

insert into penalties (Penalty_ID,Book_condition,Fee,Reason,Amount_settled,Penalty_date, Member_ID,Book_ID, Loan_ID)  values 
(3,'Tattered', 50.00, 'Book destroyed',20.00,'2026-11-29',15,7,7);

select * from penalties;

insert into members(Member_ID, Registration_date, First_name,Last_name,Email_address,Phone_number,Membership_fee,Account_number,Date_of_birth,Country,Membership)
values (17,'2025-09-30','Princilla','Rodeman','princcillar@gmail.com','+49 1837 34743',50.00,2839,'2000-06-12','Germany','Student (cancelled)');

select * from members;

insert into books_borrowed (Member_ID,Loan_date,Book_ID, Returned_date,Returned_state,Due_date,Librarian_ID,Loan_ID) values 
(17, '2026-03-15',9,NULL,'Missing','2026-03-21',1,9);

select * from books_borrowed;

insert into penalties (Penalty_ID,Book_condition,Fee,Reason,Amount_settled,Penalty_date, Member_ID,Book_ID, Loan_ID)  values 
(4,'Lost', 100.00, 'Misplaced Novel', 100.00,'2026-04-01',17,9,9);

select* from penalties;

alter table penalties
add column remaining_amount dec(10,2);

update penalties set remaining_amount = 3 where Penalty_ID = 1;
update penalties set remaining_amount = 20 where Penalty_ID = 2;
update penalties set remaining_amount = 30 where Penalty_ID = 3;
update penalties set remaining_amount = null where Penalty_ID = 4;

select * from penalties;

select * from members
where phone_number is not null;

select*
from members
order by Membership_fee desc limit 5;

select count (*)
from books_borrowed
where returned_date >= '2026-01-01' and returned_date <= '2026-12-20';

select * from authors 
where first_name like '____';

-- Finds the length of each first name, capitalizes the first name, lower cases the first name and concatanates both first and last name
select first_name, length(first_name),
upper(first_name), lower(first_name), concat(first_name ,' ',last_name) as full_name
from members;

-- current time
select now() 

-- displays each book id greater than 2 and the total numver of its pages. Then groups the rows with the same book id
select Book_ID, sum(Pages)
from books 
where Book_ID > 2
group by Book_ID;

select Book_ID, count(*), AVG(Pages) ,min(Pages) as minimum, max(Pages) as maximum
from  books
group by Book_ID;

SELECT *
FROM members
INNER JOIN books_borrowed

ON members.Member_ID = books_borrowed.Member_ID;
show tables;

alter table members
add unique (Email_address);
alter table members 
add unique (Account_number);

alter table authors 
add unique (First_name);
alter table authors 
add unique (Last_name);


























