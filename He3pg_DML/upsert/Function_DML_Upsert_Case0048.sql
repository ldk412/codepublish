--@owner:huangwei
--  @testpoint:使用upsert语句,添加关键字EXCLUDED，给主键约束插入null值，合理报错


----预置条件enable_upsert_to_merge为off
drop table if exists products14;
--建表，指定一列是主键
CREATE TABLE products14 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--使用insert...update插入一条数据,主键列插入null值;expect:null value in column "product_no" of relation "products14" violates not-null constraint
insert into  products14(name,price) values('orange',7.4) ON CONFLICT (product_no) DO UPDATE SET name=EXCLUDED.name;

--主键列插入null值;expect:null value in column "product_no" of relation "products14" violates not-null constraint
insert into  products14 values(null,'orange',7.4) ON CONFLICT (product_no) DO UPDATE SET name=EXCLUDED.name;

--主键列插入空字符串;expect:invalid input syntax for type integer: ""
insert into  products14 values('','orange',7.4) ON CONFLICT (product_no) DO UPDATE SET name=EXCLUDED.name;
drop table products14;