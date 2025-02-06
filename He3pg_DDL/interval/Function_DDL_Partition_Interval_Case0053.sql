--@owner:huangwei
-- @testpoint: 分区,创建分区表索引：GLOBAL索引,最多支持31列，超过时合理报错;postgresql不支持global索引，并且无31列限制


drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;

create table table1(
col_1 float,col_2 float,col_3 float,col_4 date,col_5 float,col_6 float,
col_7 float,col_8 float,col_9 float,col_10 float,col_11 float,col_12 float,
col_13 float,col_14 float,col_15 float,col_16 float,col_17 float,
col_18 float,col_19 float,col_20 float,col_21 float,col_22 float,
col_23 float,col_24 float,col_25 float,col_26 float,col_27 float,
col_28 float,col_29 float,col_30 float,col_31 float,col_32 float
)
partition by range (col_4);
CREATE TABLE table1_p1 PARTITION OF table1
    FOR VALUES FROM ('2020-01-01') TO ('2020-02-28');
CREATE TABLE table1_p2 PARTITION OF table1
    FOR VALUES FROM ('2020-03-01') TO ('2020-03-31');
CREATE TABLE table1_p3 PARTITION OF table1
    FOR VALUES FROM ('2020-04-01') TO ('2020-04-30');

--ERROR: syntax error at or near "global"
create index global_idx_3 on table1(col_1,col_2,col_3,col_4,col_5,
col_6,col_7,col_8,col_9,col_10,col_11,col_12,col_13,col_14,col_15,
col_16,col_17,col_18,col_19,col_20,col_21,col_22,col_23,col_24,
col_25,col_26,col_27,col_28,col_29,col_30,col_31) global;

--创建global分区索引,列数为32列
create index global_idx_4 on table1(col_1,col_2,col_3,col_4,col_5,
col_6,col_7,col_8,col_9,col_10,col_11,col_12,col_13,col_14,col_15,
col_16,col_17,col_18,col_19,col_20,col_21,col_22,col_23,col_24,
col_25,col_26,col_27,col_28,col_29,col_30,col_31,col_32);

drop index if exists global_idx_3;
drop index if exists global_idx_4;
drop table if exists table1;