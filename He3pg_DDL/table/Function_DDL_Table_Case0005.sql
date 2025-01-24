
-- @testpoint: alter table修改列的类型范围
-- @owner: jikang

drop table if exists table_alter_005;
create table table_alter_005(
c_id int, c_integer integer,
c_real real,c_float float,
c_decimal decimal(38),c_numeric numeric(38),
c_char char(50) default null, c_varchar varchar(20),
c_date date,c_timestamp timestamp
);

alter table table_alter_005 alter column c_float type float(21);
alter table table_alter_005 alter column c_decimal type decimal;

SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'table_alter_005' and a.attrelid = c.oid and a.attnum>0;
drop table if exists table_alter_005;
