create database Shopmanager;
use Shopmanager;

drop table Products;
drop table Categories;
	
create table Categories (
	category_id int primary key auto_increment,
    category_name varchar(255) not null
);

create table Products (
	products_id int primary key auto_increment,
    product_name varchar (255) not null,
    price decimal(18) not null,
    stock int not null,
    category_id int not null,
    foreign key (category_id) references categories(category_id)
);

insert into Categories(category_id, category_name)
value (1, 'Điện tử'), (2, 'Thời trang')

insert into Products(products_id, product_name,price, stock, category_id)
value 
(1, 'iPhone 15', 25000000, 10, 1),
(2, 'Samsung S23', 20000000, 5, 1),
(3, 'Áo sơ mi nam', 500000 , 50, 2),
(4, 'Giày thể thao',  1200000 , 20, 2)

update Products
set price = 26000000
where products_id = 1;

update Products
set stock = stock + 10
where category_id = 1;

delete from Products
where products_id = 4;

delete from Products
where price < 1000000;

select * from Products;

select * from Products
where stock > 15;

select * from Products
where price between 1000000 and 25000000;

select * from Products 
where not product_name = 'iPhone 15' and stock > 0;

select * from Products
where category_id <> 1 and price > 500000;



		