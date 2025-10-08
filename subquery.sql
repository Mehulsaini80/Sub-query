use sakila;

select * from actor;

select first_name from actor where actor_id=5;

select * from actor where first_name='ED';

select * from actor where first_name = (select first_name from actor where actor_id=5);    

select * from payment;

select * from payment where payment_id=3;

select amount from payment where payment_id=14;

select * from payment where amount = (select amount from payment where payment_id=14);
  
select * from payment where amount = (select amount from payment where payment_id=9);   

select * from payment;

-- get the payment_id amount and payment_date where the amount of rental id = 1476 is same 

select amount from payment where rental_id=1476;

select amount from payment where rental_id=1476;

select  payment_id,amount,payment_date,rental_id from payment where amount = (select amount from payment where rental_id=1476); 


-- get the payment id amount and payment date where the month of the table = the month of payment id 4 

select month(payment_date) from payment where payment_id=4;
select * from payment;


select payment_id,amount,payment_date from payment where month(payment_date)=(select month(payment_date) from payment where payment_id=4); 

select payment_id,amount,payment_date from payment where month(payment_date)>(select month(payment_date) from payment where payment_id=4); 

-- we can also use operators in sub query. 

-- operators are used when we use scaler subquery - scaler sub query is a query that returns only 1 row .alter

-- Get the payment id and amount from the table where the amount = the maximum amount of the table 

select max(amount) from payment ; 

select payment_id,amount from payment where amount=(select max(amount) from payment ); 






