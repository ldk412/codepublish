--@owner:huangwei
-- @testpoint: 分区键约束类型 not null，插入数据为空时合理报错


drop table if exists partition_table_001;

create table partition_table_001(
COL_1 smallint,
COL_2 char(30),
COL_3 int,
COL_4 TIMESTAMP WITHOUT TIME ZONE not null,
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
insert into partition_table_001 values (2,'bbb',2,null,false,'bbb',2.2);

--ERROR: invalid input syntax for type timestamp: ""
insert into partition_table_001 values (3,'ccc',3,'',true,'ccc',3.3);

drop table if exists partition_table_001;