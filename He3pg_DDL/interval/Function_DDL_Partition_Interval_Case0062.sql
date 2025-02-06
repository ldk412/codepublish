--@owner:huangwei
-- @testpoint: 分区,INSERT时先创建后面的分区，再创建前面的分区

drop table if exists table1;

create table table1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2018-01-01') TO ('2020-03-01');

--ERROR: no partition of relation "table1" found for row
insert into table1 values(2,'bbb',2,'2025-02-28',false,'bbb',2.2);
insert into table1 values(2,'bbb',2,'2023-02-28',false,'bbb',2.2);

--ok
insert into table1 values(2,'bbb',2,'2020-02-28',false,'bbb',2.2);
insert into table1 values(2,'bbb',2,'2019-02-28',false,'bbb',2.2);

--ERROR: no partition of relation "table1" found for row
insert into table1 values(2,'bbb',2,'2026-02-28',false,'bbb',2.2);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

drop table if exists table1;