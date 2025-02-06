--@owner:huangwei
-- @testpoint: 分区键包含default

drop table if exists partition_table_001;

create table partition_table_001(
COL_1 smallint,
COL_2 char(30),
COL_3 int,
COL_4 date default '2020-09-03',
COL_5 boolean,
COL_6 nchar(30),
COL_7 float
)
PARTITION BY RANGE (COL_4);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');


insert into partition_table_001 values (1,'aaa',1,'2025-02-23',true,'aaa',1.1);

--ERROR: no partition of relation "partition_table_001" found for row
insert into partition_table_001 values (3,'ccc',3,default,true,'ccc',3.3);
insert into partition_table_001 values (4,'ddd',4,'2025-05-23',false,'ddd',4.4);
insert into partition_table_001 values (6,'fff',6,default,false,'fff',6.6);

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

-- 查看各分区中数据
SELECT * FROM partition_table_001_p1;
SELECT * FROM partition_table_001_p2;
SELECT * FROM partition_table_001_p3;

drop table if exists partition_table_001;
