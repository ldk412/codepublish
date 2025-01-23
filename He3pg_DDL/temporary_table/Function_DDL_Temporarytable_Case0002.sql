-- @owner: zhangshuai3
-- @testpoint: 修改多列属性值，包含不存在的列，合理报错

--创建全局临时表
drop table if exists temp_table_alter_002;
create global temporary table temp_table_alter_002
(
    c_id        int,
    c_integer   integer,
    c_real      real,
    c_float     float,
    c_decimal   decimal(38),
    c_number    decimal(38),
    c_number1   decimal,
    c_number2   decimal(20, 10),
    c_numeric   numeric(38),
    c_char      char(50) default null,
    c_varchar   varchar(20),
    c_varchar2  varchar(4000),
    c_clob      text,
    c_blob      bytea,
    c_date      date,
    c_timestamp timestamp
);
--修改列属性，报错
alter table temp_table_alter_002
alter
column c_varchar type char(80),
    alter
column c_timestamp type date;
--从系统表查询表信息
select col_description(a.attrelid, a.attnum) as comment,
       format_type(a.atttypid, a.atttypmod)  as type,
       a.attname                             as name,
       a.attnotnull                          as notnull
from pg_class as c,
     pg_attribute as a
where c.relname = 'temp_table_alter_002'
  and a.attrelid = c.oid
  and a.attnum > 0;
--删表
drop table temp_table_alter_002;