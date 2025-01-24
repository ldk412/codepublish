--@owner:huangwei
--  @testpoint:使用insert...update语句插入一条数据,主键列数据不存在，其他列数据不存在，新插入一条数据


--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists products6;
CREATE TABLE products6 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step3:insert常规插入一条数据;expect:成功
insert into  products6 values(01,'grains',5.5);
select * from  products6;

--step4使用insert...update语句插入一条数据，update  name ，price列;expect:新增一条数据(02,'veggies',6.8)
insert into  products6 values(02,'veggies',6.8) ON CONFLICT (product_no) DO UPDATE SET name='veggies',price=6.8;
select * from  products6;

--step5:清理环境;expect:成功
drop table products6;