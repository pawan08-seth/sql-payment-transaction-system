select * 
from users;

select *
from transactions;

select u.name , sum(t.amount) as total_spending
from user u
join transactions t
on u.user_id = t.user_id
group by u.name;

select *
from transactions
where status = 'success';

select m.merchant_name ,
sum(t.amount) as revenue
from merchants m
join transactions t 
on m.merchant_id  = t.merchant_id 
group by m.merchant_name 
order by revenue DESC;

select u.name , m.merchant_name , p.method_name , t.amount , t.status 
from transactions t 
join users u on t.user_id  = u.user_id
join merchants m on t.merchant_id = m.merchant_id 
join payment_methods p on t.method_id = p.method_id;



select name 
from users 
where user_id in
(select user_id from transactions group by user_id having sum(amount) > 1000);

select count(*) as total_users
from users;

select count(*) as total_transactions
from transactions;

select avg(amount) as average_transactions
from transactions;

select max(amount) as highest_transaction
from transactions;

select min(amount) as lowest_transaction
from transactions;

select * 
from transactions 
where transaction_date > '2026-03-02';

select *
from users 
where city = 'delhi';

select merchant_id  , count(*) as total_transactions
from transactions 
group by merchant_id
order by total_transactions DESC;

select sum(amount) as total_revenue 
from transactions; 

select u.name , t.amount , t.transaction_date 
from transactions t 
join t.user u 
on t.user_id = u.user_id;

select merchant_name ,category 
from merchants;