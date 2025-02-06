--@owner:huangwei
-- @testpoint: interval分区,分区键数据类型为timestamp with time zone

drop table if exists partition_table_001;

create table partition_table_001 (logdate timestamp with time zone not null) 
partition by range (logdate);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-01-01 pst') TO (TIMESTAMP'2025-02-28 pst');
CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-03-01 pst') TO (TIMESTAMP'2025-03-31 pst');
CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-04-01 pst') TO (TIMESTAMP'2025-04-30 pst');

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;

insert into partition_table_001 values ('2025-02-23 pst');
insert into partition_table_001 values ('2025-03-23 -8');
insert into partition_table_001 values ('2025-04-23 America/New_York');
insert into partition_table_001 values ('2025-05-23 America/New_York');
insert into partition_table_001 values ('2025-06-23 -8:00');
insert into partition_table_001 values ('2025-07-23 PST');

-- 查看分区信息
SELECT c.relname AS partition_name
FROM pg_inherits i
         JOIN pg_class c ON i.inhrelid = c.oid
         JOIN pg_class p ON i.inhparent = p.oid
WHERE p.relname = 'partition_table_001'
ORDER BY c.relname;
	
-- 查看各分区中数据
SELECT * FROM partition_table_001_p1 ORDER BY logdate;
SELECT * FROM partition_table_001_p2 ORDER BY logdate;
SELECT * FROM partition_table_001_p3 ORDER BY logdate;

drop table if exists partition_table_001;
