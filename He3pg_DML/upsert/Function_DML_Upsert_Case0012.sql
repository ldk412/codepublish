--@owner:huangwei
--  @testpoint:使用insert...update语句插入一条数据,主键列数据已存在，其他列数据已存在，update name 列，数据未发生变化

--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists products9;
CREATE TABLE products9 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step3:insert常规插入一条数据;expect:成功
insert into  products9 values(01,'grains',5.5);
select * from  products9;

--step4使用insert...update语句插入一条数据，update name 列;expect:更新0条数据
insert into  products9 values(01,'grains',5.5) ON CONFLICT (product_no) DO UPDATE SET name='grains';
select * from  products9;

--step5:清理环境;expect:成功
drop table products9;