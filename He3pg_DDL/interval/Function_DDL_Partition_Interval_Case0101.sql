--@owner:huangwei
-- @testpoint: 分区,EXCHANGE PARTITION分区表和普通表压缩信息不一致，合理报错

drop table if exists pt1;
drop table if exists common_table1;

create table pt1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)
partition by range (col_4);

CREATE TABLE pt1_p1 PARTITION OF pt1
    FOR VALUES FROM (MINVALUE) TO ('2020-01-01');

--不支持orientation = column
create table common_table1(
col_1 smallint,
col_2 char(30),
col_3 int,
col_4 date not null,
col_5 boolean,
col_6 nchar(30),
col_7 float
)with (orientation = column, compression=high);

insert into pt1 values (1,'aaa',1,'2019-12-31',true,'aaa',1.1);

--合理报错：不存在该表
insert into common_table1 values (1,'aaa',1,'2019-12-15',true,'aaa',1.1);

--PostgreSQL 并不支持 ALTER TABLE EXCHANGE PARTITION 语法
alter table pt1 exchange partition (pt1_p1) with table common_table1;

drop table if exists pt1;
drop table if exists common_table1;