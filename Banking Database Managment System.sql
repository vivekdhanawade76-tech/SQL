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
  