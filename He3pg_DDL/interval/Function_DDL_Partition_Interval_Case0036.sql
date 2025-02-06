--@owner:huangwei
-- @testpoint: 分区


drop table if exists partition_table_001;
create table partition_table_001(
col_1 smallint check (col_1 > 0),
col_2 char(30) default 'hey boy',
col_3 int,
col_4 date primary key,
col_5 boolean,
col_6 nchar(30),
col_7 float
)partition by range (col_4);
CREATE TABLE partition_p1 PARTITION OF partition_table_001
    FOR VALUES FROM ('2018-11-01') TO ('2018-12-01');

CREATE TABLE partition_p2 PARTITION OF partition_table_001
    FOR VALUES FROM ('2018-12-01') TO ('2019-01-01');

CREATE TABLE partition_p3 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-01-01') TO ('2019-02-01');

CREATE TABLE partition_p4 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-02-01') TO ('2019-03-01');

CREATE TABLE partition_p5 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-03-01') TO ('2019-04-01');

CREATE TABLE partition_p6 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-04-01') TO ('2019-05-01');

CREATE TABLE partition_p7 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-05-01') TO ('2019-06-01');

CREATE TABLE partition_p8 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-06-01') TO ('2019-07-01');

CREATE TABLE partition_p9 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-07-01') TO ('2019-08-01');

CREATE TABLE partition_p10 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-08-01') TO ('2019-09-01');

CREATE TABLE partition_p11 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-09-01') TO ('2019-10-01');

CREATE TABLE partition_p12 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-10-01') TO ('2019-11-01');

CREATE TABLE partition_p13 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-11-01') TO ('2019-12-01');

CREATE TABLE partition_p14 PARTITION OF partition_table_001
    FOR VALUES FROM ('2019-12-01') TO ('2020-01-01');

CREATE TABLE partition_p15 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-01');

CREATE TABLE partition_p16 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-02-01') TO ('2020-03-01');

CREATE TABLE partition_p17 PARTITION OF partition_table_001
    FOR VALUES FROM ('2020-03-01') TO ('2020-04-01');