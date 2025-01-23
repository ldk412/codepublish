-- @owner: zhangshuai3
-- @testpoint: 修改数据类型，修改不存在的列合理报错；修改的列类型与插入数据类型不符，合理报错

--建表1
DROP TABLE IF EXISTS temp_table_alter_012;
create global TEMPORARY table temp_table_alter_012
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
) on commit preserve rows;
--创建索引
create
index temp_table_alter_012_idx2 on temp_table_alter_012(c_integer);
create
index temp_table_alter_012_idx3 on temp_table_alter_012(c_varchar);
create
index temp_table_alter_012_idx4 on temp_table_alter_012(c_char);
create
index temp_table_alter_012_idx5 on temp_table_alter_012(c_timestamp);
create
index temp_table_alter_012_idx6 on temp_table_alter_012(c_id,c_integer,c_number);
create
index temp_table_alter_012_idx7 on temp_table_alter_012(c_id,c_varchar,c_char,c_timestamp);
--创建约束
alter table temp_table_alter_012
    add CONSTRAINT temp_table_alter_012_pk PRIMARY KEY (c_id);
--建表2
DROP TABLE IF EXISTS temp_table_alter_012_bak;
create global TEMPORARY table temp_table_alter_012_bak
(
    a char(20)
);
--修改数据类型
alter table temp_table_alter_012
alter
column c_id type char(20);
alter table temp_table_alter_012
alter
column c_varchar type char(80),
    alter
column C_NUMBER1 type text;
alter table temp_table_alter_012
alter
column c_id type char(20);
alter table temp_table_alter_012
    alter column c_char set default 50;
--修改不存在的列，报错
alter table temp_table_alter_012
alter
column c_varchar type char(80),
    alter
column C_NUMBER4 type DATE;
--插入数据
insert into temp_table_alter_012
values ('1', 0, 3.14, 1.0002, 3.55555, 5, 7887.656, 0, 0.111111, 3.1415926, 'dghg', 'jjj', 'pokj99',
        'ywgdghghhgghe', ('101A1101'), '010101101', date_trunc('hour', timestamp '2001-02-16 20:38:40'),
        to_timestamp('2019-01-03 14:58:54.000000', 'YYYY-MM-DD HH24:MI:SS.FFFFFF'));
--修改类型
alter table temp_table_alter_012
alter
column c_id type int;
--修改类型，报错
alter table temp_table_alter_012
alter
column c_varchar type float8,
    alter
column C_NUMBER1 type date;
--删表
drop table temp_table_alter_012;
drop table temp_table_alter_012_bak;


