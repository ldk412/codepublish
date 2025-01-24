
-- @testpoint: 修改所有列的数据类型为 char
-- @owner: jikang
drop table if exists table_alter_008;
create table table_alter_008(
c_id int, c_integer integer,
c_real real,c_float float,
c_decimal decimal(38), c_numeric numeric(38),
c_char char(50) default null, c_varchar varchar(20),
c_date date,c_timestamp timestamp
);

alter table table_alter_008
    alter column c_id type char(10),
    alter column c_integer type char(10),
    alter column c_real type char(10),
    alter column c_float type char(10),
    alter column c_decimal type char(10),
    alter column c_numeric type char(10),
    alter column c_char type char(10),
    alter column c_varchar type char(10),
    alter column c_date type char(10),
    alter column c_timestamp type char(10);

SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'table_alter_008' and a.attrelid = c.oid and a.attnum>0;
drop table if exists table_alter_008;
