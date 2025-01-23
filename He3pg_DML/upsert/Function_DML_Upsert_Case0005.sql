--  @owner:huangwei
--  @testpoint:创建表时指定其中一列是主键约束,主键约束上常规插入null值，合理报错

--step1:建表指定一列是主键;expect:成功
drop table if exists products2;
CREATE TABLE products2 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step2:主键约束上常规插入null值;expect:null value in column "product_no" of relation "products2" violates not-null constraint
insert into  products2(name, price) values('grains',5.5);

--step2:主键约束上常规插入null值;expect:null value in column "product_no" of relation "products2" violates not-null constraint
insert into  products2 values(null,'grains',5.5);

--step3:清理环境;expect:成功
drop table products2;
