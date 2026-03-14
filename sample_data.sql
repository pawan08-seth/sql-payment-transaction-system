use payment_system;


insert into user 
(name , email, city)
values
('Rahul Sharma','rahul@gmail.com','Delhi'),
('Priya Singh','priya@gmail.com','Mumbai'),
('Amit Verma','amit@gmail.com','Lucknow');

insert into payment_methods
(method_name)
values
('UPI'),
('Credit Card'),
('Net Banking');

insert into merchants
(name , category)
values
('Amazon','Ecommerce'),
('Swiggy','Food'),
('Flipkart','Ecommerce');

insert into transactions
(user_id , merchant_id , method_id , amount , status , transaction_date)
values
(1,1,1,1500,'SUCCESS','2026-03-01'),
(2,2,1,350,'SUCCESS','2026-03-02'),
(3,3,2,2200,'FAILED','2026-03-03'),
(1,2,3,500,'SUCCESS','2026-03-04');
