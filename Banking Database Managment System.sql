create database BankingDB;
use BankingDB;

create table customers (
    customer_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    phone varchar(15),
    account_creation_date date
);

create table accounts (
    account_id int primary key,
    customer_id int,
    account_type varchar(20) not null,
    balance decimal(10,2) not null default 0.00 check (balance >= 0),
    foreign key (customer_id) references customers(customer_id)
);


create table transactions (
    transaction_id int primary key,
    account_id int not null,
    transaction_date date not null,
    amount decimal(10,2) not null check (amount > 0),
    transaction_type varchar(20) not null,
    foreign key (account_id) references accounts(account_id)
);


create table branches (
    branch_id int primary key,
    branch_name varchar(100) not null,
    branch_address varchar(200) not null,
    branch_phone varchar(15)
);

create table AccountBranches (
    AssignmentDate date
);

create table loans (
    loan_id int,
    loan_amount decimal(10,2),
    interest_rate decimal(5,2),
    start_date date,
    end_date date
);

alter table customers
add date_of_birth date;

alter table customers
modify phone varchar(20);

alter table accounts
add constraint chk_min_balance
check (balance >= 1000);

drop table AccountBranches;

alter table accounts
add customer_id int;

alter table accounts
add constraint fk_accounts_customers
foreign key (customer_id)
references customers(customer_id);

alter table customers
modify first_name varchar(50) not null;

alter table customers
add constraint uq_email unique (email);

desc accounts;
desc loans;
desc transactions;
desc branches;

use bankingdb;

alter table loans
  add primary key (loan_id);

alter table loans
  add column customer_id int,
  add constraint fk_loans_customer
  foreign key (customer_id) references customers(customer_id);


alter table accounts
  add column branch_id int,
  add constraint fk_accounts_branch
  foreign key (branch_id) references branches(branch_id);

alter table accounts
  add constraint fk_accounts_customer
  foreign key (customer_id) references customers(customer_id);
  
insert into customers
(customer_id, first_name, last_name, email, phone, date_of_birth)
values
(101, 'rahul', 'sharma', 'rahul@gmail.com', '9876543210', '1998-04-15'),
(102, 'priya', 'patil', 'priya.patil@gmail.com', '9823456789', '1999-08-22'),
(103, 'amit', 'deshmukh', 'amit.d@gmail.com', '9765432109', '1995-11-05'),
(104, 'sneha', 'kulkarni', 'sneha.k@gmail.com', '9123456780', '2000-01-30');

use bankingdb;
select * from accounts;


insert into accounts (account_id, customer_id, account_type, balance)
values
(201, 101, 'savings', 10000.00),
(202, 102, 'savings', 25000.00),
(203, 103, 'current', 15000.00),
(204, 104, 'savings', 12000.00),
(205, 101, 'current', 30000.00);


insert into transactions
(transaction_id, account_id, transaction_type, amount, transaction_date)
values
(301, 201, 'deposit', 5000.00, '2026-12-01'),
(302, 202, 'withdrawal', 10000.00, '2026-12-03'),
(303, 203, 'deposit', 2000.00, '2026-12-05'),
(304, 204, 'withdrawal', 3500.00, '2026-12-10'),
(305, 205, 'deposit', 15000.00, '2026-12-15');


insert into branches
(branch_id, branch_name, branch_address, branch_phone)
values
(1, 'pune main', 'mg road, camp, pune, maharashtra 411001', '02026123456'),
(2, 'mumbai fort', 'horniman circle, fort, mumbai, maharashtra 400001', '02222654321'),
(3, 'nashik road', 'dwarka circle, nashik, maharashtra 422011', '02532456789'),
(4, 'nagpur civil lines', 'mount road, sadar, nagpur, maharashtra 440001', '07122534120'),
(5, 'aurangabad cidco', 'jalna road, cidco, aurangabad, maharashtra 431003', '02402485612');


insert into loans
(loan_id, loan_amount, interest_rate, start_date, end_date, customer_id)
values
(401, 500000.00, 8.50, '2026-01-10', '2031-01-10', 101),
(402, 250000.00, 10.25, '2026-03-15', '2029-03-15', 102),
(403, 1200000.00, 8.75, '2026-05-01', '2036-05-01', 103),
(404, 150000.00, 11.00, '2026-07-20', '2028-07-20', 104),
(405, 750000.00, 9.40, '2026-09-01', '2031-09-01', 101);


select * from accounts;
select * from customers;
select * from transactions;
select * from loans;
select * from branches;


set sql_safe_updates = 0;

update customers
set phone = '9999999999'
where customer_id = 101;

select * from customers
where customer_id = 101;

update customers
set email = 'rahul.sharma@gmail.com'
where customer_id = 101;

select * from customers
where customer_id = 101;

update accounts
set balance = 30000.00
where account_id = 201;

delete from transactions
where transaction_id = 302;

select * from transactions;

delete from accounts
where account_id = 202;

select * from transactions;

