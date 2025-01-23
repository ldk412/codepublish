-- @owner: zhangshuai3
-- @testpoint: 修改所有列的数据类型为text

--创建全局临时表
drop table if exists temp_table_alter_007;
create global temporary table temp_table_alter_007
(
    c_id        int,
    c_integer   integer,
    c_real      real,
    c_float     float,
    c_double    numeric,
    c_decimal   decimal(38),
    c_number    decimal(38),
    c_number1   decimal,
    c_number2   decimal(20, 10),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_varchar2  varchar(4000),
    c_clob      text,
    c_raw       bytea,
    c_blob      bytea,
    c_date      date,
    c_timestamp timestamp
);
--修改数据类型
alter table temp_table_alter_007
alter
column c_id type text,
    alter
column c_integer type text,
    alter
column c_real type text,
    alter
column c_float type text,
    alter
column c_double type text,
    alter
column c_decimal type text,
    alter
column c_number type text,
    alter
column c_number1 type text,
    alter
column c_number2 type text,
    alter
column c_numeric type text,
    alter
column c_char type text,
    alter
column c_varchar type text,
    alter
column c_varchar2 type text,
    alter
column c_clob type text,
    alter
column c_raw type text,
    alter
column c_timestamp type text,
    alter
column c_blob type text;
--插入数据
insert into temp_table_alter_007 (c_double, c_raw)
values (10.258, ('deadbeef'));
insert into temp_table_alter_007 (c_double, c_raw)
values (1589.521, '测试');
--查询表查询表信息
select *
from temp_table_alter_007;
--删表
drop table temp_table_alter_007;