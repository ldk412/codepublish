--@owner:huangwei
-- @testpoint: interval分区,创建时声明like子句,源表不存在,合理报错


drop table if exists table2;

--ERROR: relation "table1" does not exist
create table table2(
like table1 including indexes
)
partition by range (col_4);

CREATE TABLE partition_table_001_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-01-01') TO ('2025-02-28');
CREATE TABLE partition_table_001_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-03-01') TO ('2025-03-31');
CREATE TABLE partition_table_001_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2025-04-01') TO ('2025-04-30');

drop table if exists table2;