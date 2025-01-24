--@owner:huangwei
--  @testpoint:使用insert...update语句插入一条数据,主键列数据不存在，其他列数据已存在，update主键列


--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists products4;
CREATE TABLE products4 (
    product_no integer PRIMARY KEY,
    name text,
    price numeric
);

--step3:insert常规插入一条数据;expect:成功
insert into  products4 values(01,'grains',5.5);
select * from  products4;

--step4使用insert...update语句插入一条数据主键不重复，update  product_no列;expect:成功
INSERT INTO products4 values('02', 'grains1', 5.5) ON CONFLICT (product_no) DO UPDATE SET product_no = '01';
select * from  products4;

--step5:清理环境;expect:成功
drop table products4;
