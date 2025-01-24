--@owner:huangwei
--  @testpoint:使用insert...update语句插入一条数据,主键列数据已存在，其他列数据不存在，更新name,price列数据

--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists products8;
CREATE TABLE products8 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step3:insert常规插入一条数据;expect:成功
insert into  products8 values(01,'grains',5.5);
select * from  products8;

--step4使用insert...update语句插入一条数据，update  name,price列;expect:数据(01,'grains',5.5)更改为(01,'veggies',6.8)
insert into  products8 values(01,'veggies',6.8) ON CONFLICT (product_no) DO UPDATE SET name='veggies', price=6.8;
select * from  products8;

--step5:清理环境;expect:成功
drop table products8;