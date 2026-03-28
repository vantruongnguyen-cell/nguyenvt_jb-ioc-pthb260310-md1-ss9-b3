create table products(
	product_id serial primary key,
	category_id int,
	price numeric(10,2),
	stock_quantity int
);

explain analyze
select *
from products
where category_id = 10
order by price;

create index idx_products_category on products(category_id);
cluster products using idx_products_category	;

create index idx_products_price on products(price);