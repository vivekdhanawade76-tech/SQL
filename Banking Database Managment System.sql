SHOW DATABASES;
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

describe customers