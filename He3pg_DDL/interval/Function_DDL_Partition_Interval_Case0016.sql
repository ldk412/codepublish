--@owner:huangwei
-- @testpoint: 分区键约束类型 primary key,插入数据重复时合理报错


drop table if exists partition_table_001;

create table partition_table_001( 
COL_1 smallint,
COL_2 char(30),
COL_3 int,
COL_4 TIMESTAMP WITH TIME ZONE primary key,
COL_5 boolean, 
COL_6 nchar(30),
COL_7 float
)
PARTITION BY RANGE (COL_4);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-01-01 pst') TO (TIMESTAMP'2025-02-28 pst');

CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-03-01 pst') TO (TIMESTAMP'2025-03-31 pst');

CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-04-01 pst') TO (TIMESTAMP'2025-04-30 pst');


insert into partition_table_001 values (1,'aaa',1,'2025-02-23 pst',true,'aaa',1.1);
insert into partition_table_001 values (2,'bbb',2,'2025-03-23 -8',false,'bbb',2.2);

--ERROR: duplicate key value violates unique constraint "partition_table_001_p2_pkey"
insert into partition_table_001 values (2,'bbb',2,'2025-03-23 -8',false,'bbb',2.2);

drop table if exists partition_table_001;