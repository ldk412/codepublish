--@owner:huangwei
-- @testpoint: 分区,创建时声明like子句,指定including partition，不支持
drop table if exists partiton_table_001;
drop table if exists partiton_table_002;
drop table if exists partition_table_001_p1;
drop table if exists partition_table_001_p2;
drop table if exists partition_table_001_p3;

create table partiton_table_001(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
drop table if exists partition_table_001_p1;
CREATE TABLE partition_table_001_p1 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partiton_table_001
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');

--expect:不支持including partition
create table partiton_table_002(
like partiton_table_001 including partition);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partiton_table_002'
ORDER BY c.relname;

-- 插入数据
insert into partiton_table_002 values (1,'aaa',1,'2020-02-23',true,'aaa',1.1);
insert into partiton_table_002 values (2,'bbb',2,'2020-03-23',false,'bbb',2.2);
insert into partiton_table_002 values (3,'ccc',3,'2020-04-23',true,'ccc',3.3);
insert into partiton_table_002 values (4,'ddd',4,'2020-05-23',false,'ddd',4.4);
insert into partiton_table_002 values (5,'eee',5,'2020-06-23',true,'eee',5.5);
insert into partiton_table_002 values (6,'fff',6,'2020-07-23',false,'fff',6.6);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partiton_table_002'
ORDER BY c.relname;

-- 查看各分区中数据
select * from partiton_table_002 partition (partiton_table_001_p1)order by col_4;
select * from partiton_table_002 partition (partiton_table_001_p2)order by col_4;
select * from partiton_table_002 partition (partiton_table_001_p3)order by col_4;
select * from partiton_table_002 partition (sys_p1)order by col_4;
select * from partiton_table_002 partition (sys_p2)order by col_4;
select * from partiton_table_002 partition (sys_p3)order by col_4;

drop table if exists partiton_table_001;
drop table if exists partiton_table_002;
drop table if exists partition_table_001_p1;
drop table if exists partition_table_001_p2;
drop table if exists partition_table_001_p3;