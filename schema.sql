create database payment_system;

use payment_system;

create table users(
    user_id int primary key auto_increment,
    name varchar(100),
    email varchar(100) unique,
    city varchar(50)
);

create table payment_methods(
    method_id int primary key auto_increment,
    method_name varchar(50)
);

create table merchants(
    merchant_id int primary key auto_increment,
    name varchar(100),
    category varchar(50)
);

create table transactions(
    transaction_id int primary key auto_increment,
    user_id int,
    merchant_id int,
    method_id int,
    amount decimal(10 ,2),
    status varchar(20),
    transaction_date date,
    foreign key (user_id) references users(user_id),
    foreign key (merchant_id) references merchants(merchant_id),
    foreign key (method_id) references payment_methods(method_id)

);