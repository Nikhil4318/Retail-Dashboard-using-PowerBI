create database Dashboard;
create schema component;
show tables;
select * from messy_data;
desc table Messy_data;
select distinct order_id from Messy_data;
update messy_data set order_id=trim(order_id);
update messy_data set CUSTOMER_ID=trim(CUSTOMER_ID);
update messy_data set CUSTOMER_NAME=trim(CUSTOMER_NAME);
update messy_data set AGE=trim(AGE);
update messy_data set PHONE_NO=trim(PHONE_NO);
update messy_data set EMAIL=trim(EMAIL);
update messy_data set ADDRESS=trim(ADDRESS);
update messy_data set CITY=trim(CITY);
update messy_data set GENDER=trim(GENDER);
update messy_data set  notes=trim(notes);
update  messy_data set  PAYMENT_MODE=trim(PAYMENT_MODE);
update  messy_data set  ORDER_STATUS=trim(ORDER_STATUS);
update  messy_data set  RETURNED=trim(RETURNED);
update  messy_data set  RATING=trim(RATING);
update  messy_data set  STORE=trim(STORE);
update messy_data set order_date=trim(ORDER_DATE);
update messy_data set ship_date=trim(SHIP_DATE);
update messy_data set product=trim(PRODUCT);
update messy_data set category=trim(CATEGORY);
update messy_data set qty=trim(QTY);
update messy_data set unit_price=trim(UNIT_PRICE);
update messy_data set discount=trim(DISCOUNT);
update messy_data set total_amount=trim(TOTAL_AMOUNT);

select * from messy_data;  

alter table messy_data modify column order_id int;

update messy_data set order_id=right(order_id,4);

update messy_data set order_id=concat('ord',order_id);

select order_id from messy_data where length(order_id)>6;

select distinct order_id,* from messy_data where left(order_id,1) not in ('1','2','3');

delete from messy_data where order_id=' ---';

deleTe fRom MESSY_DATA where order_id noT in 
(selecT oRder_id from messy_data limiT 1000);


-- select order_id, dense_rank() over(partition by customer_name order by order_id) from messy_data where order_id=1424;

select * from messy_data;
select count(order_id) from messy_data;
select count(customer_id) from messy_data;
select count(customer_name) from messy_data;
select count(gender) from messy_data;
select count(age) from messy_data;
select count(phone_no) from messy_data;
select count(email) from messy_data;
select count(city) from messy_data;
select count(order_date) from messy_data;
select count(product) from messy_data;
select count(category) from messy_data;
select count(qty) from messy_data;
select count(unit_price) from messy_data;
select count(discount) from messy_data;
select count(total_amount) from messy_data;
select count(payment_mode) from messy_data;
select count(order_status) from messy_data;
select count(returned) from messy_data;
select count(rating) from messy_data;
select count(store) from messy_data;





update messy_data set order_date=
case
WHEN order_date LIKE '____-__-__%' THEN TRY_TO_DATE(LEFT(order_date, 10), 'YYYY-MM-DD')
WHEN order_date LIKE '%/%'  THEN TRY_TO_DATE(order_date, 'MM/DD/YYYY')
WHEN order_date LIKE '__.__.__'  THEN TRY_TO_DATE(order_date, 'DD.MM.YY')
END;

update messy_data set email=CONCAT(LEFT(email, LENGTH(email) - 10), 'gmail.com') where right(email,10) in (' gmail.com');

update messy_data set phone_no=
case
when len(phone_no)<10 or phone_no is null then '9876543210'
else phone_no
end;

update messy_data set customer_name=(select substr(email,1,(position('@' in email)-1)));
update messy_data set customer_name=trim(customer_name);
update messy_data set customer_name=replace(customer_name,'.',' ');
update messy_data set customer_name=substr(email, 1, POSITION('@' IN email) - 1) where trim(customer_name)='';
delete from messy_data where email='not provided';
delete from messy_data where customer_id is null;

update messy_data set customer_id=concat(upper(left(customer_id,len(customer_id)-3)),right(customer_id,3));



DELETE FROM messy_data WHERE customer_id IN (
    SELECT customer_id FROM (
        SELECT customer_id,dense_rank() OVER (PARTITION BY customer_name ORDER BY order_date) AS rn FROM messy_data
    )
    WHERE rn > 1
);

update messy_data set store=INITCAP(store);