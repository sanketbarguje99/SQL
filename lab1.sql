show databases;

create database BankingDB;

use BankingDB;

create table customers(
customerID  int,
firstname varchar(50),
lastname varchar(50),
email varchar(50),
phone varchar(15),
accountcreationdate date
);

drop table customers;