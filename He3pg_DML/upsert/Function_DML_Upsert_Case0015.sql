--@owner:huangwei
--  @testpoint:使用insert...update插入两条重复数据，


--step1:预置条件enable_upsert_to_merge为off

--step2:建表指定一列是主键;expect:成功
drop table if exists upsert1;
create table upsert1(id int primary key,age int,count int);

--常规insert插入一条数据
insert into upsert1 values (1,1,1),(4,4,4);
select * from upsert1;

--插入两条重复数据,第一条数据更新为(1,2,3)
INSERT INTO upsert1 (id, age, count)
VALUES (1, 2, 3)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

INSERT INTO upsert1 (id, age, count)
VALUES (1, 2, 3)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

drop table upsert1;
