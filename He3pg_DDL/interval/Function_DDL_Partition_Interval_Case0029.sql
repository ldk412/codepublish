--@owner:huangwei
-- @testpoint: 分区,创建时声明like子句,源表及新表都是分区表,指定INCLUDING ALL,违背约束合理报错

drop table if exists common_table_001;
drop table if exists partition_table_001;

-- 创建普通表作为分区表like的源表
create table common_table_001(
col_1 smallint check (col_1 > 0),
col_2 char(30) default 'hey boy',
col_3 int,
col_4 date primary key,
col_5 boolean,
col_6 nchar(30),
col_7 float)
partition by range (col_4);

CREATE TABLE partition_p1 PARTITION OF common_table_001
    FOR VALUES FROM ('2017-01-01') TO ('2017-12-31');
CREATE TABLE partition_p2 PARTITION OF common_table_001
    FOR VALUES FROM ('2018-01-01') TO ('2018-12-31');
CREATE TABLE partition_p3 PARTITION OF common_table_001
    FOR VALUES FROM ('2019-01-01') TO ('2019-12-31');

-- 创建唯一索引
create unique index idx_001 on common_table_001(col_4);
-- 创建列注释
comment on column common_table_001.col_6 is 'this is a comment to be verified.';
select description from pg_description where objoid=(select oid from pg_class where relname='common_table_001');
-- 修改字段storage类型
select attname, attstorage from pg_catalog.pg_attribute where attname = 'col_2'
and attrelid = (select oid from pg_class where relname='common_table_001');
alter table common_table_001 alter col_2 set storage main;

-- like指定所有选项
create table partition_table_001(
like common_table_001 including all);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

-- 验证check，被继承
insert into partition_table_001 values (-2,'aaa',1,'2017-02-23',true,'aaa',1.1);
-- 验证default,被继承
insert into partition_table_001 values (2,default,2,'2017-03-23',false,'bbb',2.2);
-- 验证unique，唯一约束被继承
insert into partition_table_001 values (3,'ccc',3,'2018-04-23',true,'ccc',3.3);
insert into partition_table_001 values (4,'ccc',3,'2018-04-23',true,'ccc',3.3);
-- 验证注释，被继承
select description from pg_description where objoid=(select oid from pg_class where relname='partition_table_001');
-- 验证索引，唯一索引被继承
insert into partition_table_001 values (5,'eee',5,'2020-06-23',true,'eee',5.5);
insert into partition_table_001 values (6,'fff',6,'2020-06-23',false,'fff',6.6);
-- 验证storage,被继承
select attname, attstorage from pg_catalog.pg_attribute where attname = 'col_2'
and attrelid = (select oid from pg_class where relname='common_table_001');
select attname, attstorage from pg_catalog.pg_attribute where attname = 'col_2'
and attrelid = (select oid from pg_class where relname='partition_table_001');

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

-- 查看各分区中数据
SELECT * FROM partition_p1;
SELECT * FROM partition_p2;
SELECT * FROM partition_p3;

drop table if exists common_table_001;
drop table if exists partition_table_001;