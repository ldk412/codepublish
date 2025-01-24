--@owner:huangwei
--  @testpoint:使用insert...update插入两条数据重复数据，添加关键字EXCLUDED,主键和其他列数据均已存在，合理报错


--预置条件enable_upsert_to_merge为off
drop table if exists upsert_a1;
--建表，指定一列是主键
create table upsert1_a1(id int primary key,age int,count int);
--常规插入一条数据
insert into upsert1_a1 values (1,1,1),(4,4,4);
select * from upsert1_a1;

INSERT INTO upsert1_a1 (id, age, count)
VALUES (1, 2, 3)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

INSERT INTO upsert1_a1 (id, age, count)
VALUES (1, 2, 3)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

SELECT * FROM upsert1_a1;

-- 插入两条不重复数据，原数据(1,2,3)更改为(1,7,8)
-- 使用分步插入，避免一次操作中多次更新同一行
INSERT INTO upsert1_a1 (id, age, count)
VALUES (1, 5, 7)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

INSERT INTO upsert1_a1 (id, age, count)
VALUES (1, 7, 8)
ON CONFLICT (id)
    DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;

select * from upsert1_a1;
drop table upsert1_a1;