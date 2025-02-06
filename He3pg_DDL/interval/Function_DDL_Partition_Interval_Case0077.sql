--@owner:huangwei
-- @testpoint: 分区,ALTER TABLE TRUNCATE PARTITION清理表分区的数据


drop table if exists test1;

create table test1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean, 
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE table1_p1 PARTITION OF test1
    FOR VALUES FROM (MINVALUE) TO ('2020-05-01');

-- 插入数据
insert into test1 values (1,'aaa',1,'2019-02-28',true,'aaa',1.1);
insert into test1 values (2,'bbb',2,'2020-02-28',false,'bbb',2.2);
insert into test1 values (3,'ccc',3,'2020-02-29',true,'ccc',3.3);

--ERROR: no partition of relation "test1" found for row
insert into test1 values (4,'ddd',4,'2021-02-28',false,'ddd',4.4);
insert into test1 values (5,'eee',5,'2022-02-28',true,'eee',5.5);
insert into test1 values (6,'fff',6,'2023-02-28',false,'fff',6.6);
insert into test1 values (7,'fff',7,'2024-02-29',false,'fff',6.6);

-- @查看分区表信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'test9'
ORDER BY c.relname;

	
-- 查看各分区中数据
select * from test1 partition (xhy_test_p1)order by col_4;
select * from test1 partition (sys_p1)order by col_4;
select * from test1 partition (sys_p2)order by col_4;
select * from test1 partition (sys_p3)order by col_4;
select * from test1 partition (sys_p4)order by col_4;
select * from test1 partition (sys_p5)order by col_4;

-- truncate partition
--ERROR: syntax error at or near "truncate"
alter table test1 truncate partition xhy_test_p1;
alter table test1 truncate partition sys_p2;
alter table test1 truncate partition sys_p5;
-- 查看各分区中数据
select * from test1 partition (xhy_test_p1)order by col_4;
select * from test1 partition (sys_p1)order by col_4;
select * from test1 partition (sys_p2)order by col_4;
select * from test1 partition (sys_p3)order by col_4;
select * from test1 partition (sys_p4)order by col_4;
select * from test1 partition (sys_p5)order by col_4;

drop table if exists xhy_test;