-- @owner: zhangshuai3
-- @testpoint: 给表中插入数据，再创建视图

--建表
drop table if exists table_view_002 cascade;
create table table_view_002
(
    c_id        int,
    c_integer   integer,
    c_real      real,
    c_float     float,
    c_double    integer,
    c_decimal   decimal(38),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_timestamp timestamp
);
--插入数据
insert into table_view_002
values (1, 0, 3.14, 1.0002, 3.55555, 5, 3.1415926, 'dghg', 'jjj',
        to_timestamp('2019-01-03 14:58:54.000000', 'yyyy-mm-dd hh24:mi:ss.ffffff'));
insert into table_view_002
values (10, 0, 3.14, 1.0002, 3.55555, 5, 78847.656, 'dtgfghg', 'jjj',
        to_timestamp('2019-01-03 14:58:54.000000', 'yyyy-mm-dd hh24:mi:ss.ffffff'));
--查询
select count(*)
from table_view_002;
--创建视图
create or replace view temp_view_002 as
select c_id, c_double, c_varchar
from table_view_002;
--查看视图
select count(*)
from temp_view_002;
--删除视图
drop view temp_view_002;
--删表
drop table table_view_002;