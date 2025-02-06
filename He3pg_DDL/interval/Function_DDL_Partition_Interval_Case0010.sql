--@owner:huangwei
-- @testpoint:创建分区

drop table if exists partition_table_001;

create table partition_table_001 (col1 date not null) partition by range (col1);
;

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-01-01 pst') TO (TIMESTAMP'2025-02-28 pst');

drop table if exists partition_table_001;

create table partition_table_001 (col1 date not null) partition by range (col1);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM (TIMESTAMP '2025-01-01 pst') TO (TIMESTAMP'2025-02-28 pst');

drop table if exists partition_table_001;