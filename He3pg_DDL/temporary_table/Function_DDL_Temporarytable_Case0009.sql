-- @owner: zhangshuai3
-- @testpoint: 无法进行隐式转换的类型间互相修改类型，合理报错

--创建全局临时表
drop table if exists temp_table_alter_009;
create global temporary table temp_table_alter_009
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
--修改类型
alter table temp_table_alter_009 alter column c_integer type char(60);
alter table temp_table_alter_009 alter column c_float type int;
alter table temp_table_alter_009 alter column c_number type char(60);
--修改日期型为real型，合理报错
alter table temp_table_alter_009 alter column c_date type real;
--插入数据
insert into temp_table_alter_009
values (1, 0, 3.14, 1.0002, 3.55555, 5, 7887.656, 0, 0.111111, 3.1415926, 'dghg', 'jjj', 'pokj99',
        'ywgdghghhgghe', ('101a1101'), ('010101101')::bytea, date_trunc('hour', timestamp '2001-02-16 20:38:40'),
        to_timestamp('2019-01-03 14:58:54.000000', 'yyyy-mm-dd hh24:mi:ss.ffffff'));
--查询表
select *
from temp_table_alter_009;
--删表
drop table temp_table_alter_009;
