--  @owner:huangwei
--  @testpoint:创建表时指定其中一列是主键约束,主键约束上常规插入重复值，合理报错

--step1:建表指定一列是主键;expect:成功
drop table if exists products1;
CREATE TABLE products1 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step2:主键约束上常规插入重复值;expect:duplicate key value violates unique constraint "products1_pkey"
insert into  products1 values(01,'grains',5.5);
select * from products1;
insert into  products1 values(01,'grains',5.5);

--step3:清理环境;expect:成功
drop table products1;
