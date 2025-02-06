--@owner:huangwei
-- @testpoint: interval分区,创建分区表索引，在相同属性列上，分区LOCAL索引与GLOBAL索引不能共存。合理报错,不支持global与local

drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;

create table table1
(
    w_warehouse_sq_ft         date                       ,
    w_street_number           char(10)                   ,
    w_street_name             varchar(60)                ,
    w_gmt_offset              decimal(5,2)
)
partition by range (w_warehouse_sq_ft);
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');

--ERROR: syntax error at or near "global"
create index global_idx_3 on table1(w_warehouse_sq_ft) global;
--ERROR: syntax error at or near "local"
create index global_idx_4 on table1(w_warehouse_sq_ft) local
(
    partition col_4_index1,
    partition col_4_index2,
    partition col_4_index3
);

drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;