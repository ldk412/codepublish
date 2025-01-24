--@owner:huangwei
--  @testpoint:使用insert...update语句插入一条数据,主键列数据不存在，其他列数据不存在，新插入一条数据


--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists products5;
CREATE TABLE products5 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step3:insert常规插入一条数据;expect:成功
insert into  products5 values(01,'grains',5.5);
select * from  products5;

--step4使用insert...update语句插入一条数据主键不重复，主键不重复，update name 列;expect:成功新增一条数据(02,'veggies',6.8)
insert into  products5 values(02,'veggies',6.8) ON CONFLICT (product_no) DO UPDATE SET name='veggies';
select * from  products5;

--step5:清理环境;expect:成功
drop table products5;