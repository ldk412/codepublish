--@owner:huangwei
-- @testpoint:分区同时指定多个分区键,合理报错

drop table if exists partition_table_001;

create table partition_table_001( 
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean, 
col_6 nchar(30),
col_7 float,
col_8 date,
col_9 date
)
partition by range (col_4,col_8,col_9);

--合理报错，ERROR: FROM must specify exactly one value per partitioning column
CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');

drop table if exists partition_table_001;
