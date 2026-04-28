create database OnlineBookStore;
Drop table if exists Books;
Create table Books(
  Book_ID SERIAL PRIMARY KEY,
  Title Varchar (100),
  Author varchar(100),
  Genre varchar(50),
  Published_Year int,
  Price Numeric (10,2),
  Stock int
);
Drop table if exists customers;
create table customers(
   customer_id serial primary key,
   Name varchar(100),
   Email varchar(100),
   phone numeric(10),
   city varchar (50),
   country varchar (150)
);
drop table if exists orders;
create table orders(
   order_id serial primary key,
   customer_id int references customers(customer_id),
   book_id int references books(book_id),
   order_date date,
   quantity int,
   total_amount numeric(10,2) 
);
select * from Books;
select * from customers;
select * from orders;

-- retrive all books in "Fiction" genre
select * from Books where lower(Genre) ='fiction';
--find boooks published after year 1950
select * from Books where Publisher_Year>1950;
-- list all the customer from the canada
select * from customers where lower(country) ='canada';
--show orders placed in november 2023
select * from orders where order_date between '2023-11-01' and '2023-11-30';
--retrive the total books of available here
select sum(stock) from Books ;
-- find the details of the most expensive books
select max(price) from books;
--show all customer ordered more than once
select * from orders where quantity>1;
-- retrive all orders where the total amount exceeds$20
select * from orders where total_amount>20;
--list all the genre in books table
select distinct(genre) from books;
-- find the book with lowest stock
select * from books  order by stock  limit 1;
-- calculate the total revenue generated from all orders
select sum(total_amount) from orders  as revenue


--ADVANCE QUERY--
select b.genre,sum(o.quantity )  as total_books from orders o  join books b on o.book_id = b.book_id
group by b.genre;

-- find average of genre  fantasty
select avg(price) from books where lower(genre)='fantasy'
-- customer with atleast 2 orders
select customer_id , quantity from orders where quantity>=2;

--most frequnetly ordered
select o.book_id,b.title ,count(o.order_id) as order_count
from orders o 
join  books b  on o.book_id = b.book_id
group  by o.book_id,b.title
order by order_count desc limit 1;

--top 3 expensive fantasy
select * from books
where lower(genre) ='fantasy'
order by price desc limit 3

-- retrive the total qty sold by each author
select sum( o.quantity) ,b.author as total_books_sold
from orders o
join books b on o.book_id = b.book_id
group by b.author;

-- city where amunt >30
select distinct(city),total_amount from orders o  join customers c on
c.customer_id = o.customer_id where total_amount>30;

--find the customer who most spent on orders
select c.customer_id,c.name ,sum(o.total_amount) as ttoal_spend
from orders o join customers c on o.customer_id=c.customer_id
group by c.customer_id,c.name 
order by ttoal_spend desc;

--calulate the stock remaining after fulfilling all orders
select b.title,b.book_id ,b.stock,coalesce (sum(o.quantity),0) 
as order_qty , b.stock-coalesce(sum(o.quantity),0) as rem_qty
from books b  left join  orders o on o.book_id= b.book_id 
group by b.book_id

