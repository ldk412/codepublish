--@owner:huangwei
-- @testpoint: 分区数据类型与分区键不一致，合理报错


drop table if exists partition_table_001;

create table partition_table_001( 
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date,
col_5 boolean, 
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

--合理报错，ERROR: specified value cannot be cast to type date for column "col_4"
CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (100) TO (200);