--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE DROP PARTITION删除仅有的分区，合理报错

drop table if exists my_ptb1;

create table my_ptb1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);
CREATE TABLE my_ptb1_p1 PARTITION OF my_ptb1
    FOR VALUES FROM (MINVALUE) TO ('2020-03-01');

----不支持 ALTER TABLE DROP PARTITION 语法
alter table my_ptb1 drop partition my_ptb1_p1;

drop table my_ptb1_p1;

--ERROR: no partition of relation "my_ptb1" found for row
insert into my_ptb1_p1 values (4,'ddd',4,'2020-05-23',false,'ddd',4.4);

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

--ERROR: table "my_ptb1_p1" does not exist
drop table my_ptb1_p1;

--ERROR: table "sys_p1" does not exist
drop table sys_p1;

SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'my_ptb1'
ORDER BY c.relname;

drop table if exists my_ptb1;