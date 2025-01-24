-- @testpoint: 修改的列的数据类型范围不对，合理报错
-- @owner: jikang
drop table if exists test_modify cascade;
create table test_modify(
c_id int,
c_integer integer,
c_real real,
c_float float,
c_cdouble float,
c_decimal decimal(38),
c_number numeric(38),
c_number1 numeric,
c_number2 numeric(20,10),
c_numeric numeric(38),
c_char char(50) default null,
c_varchar varchar(20),
c_varchar2 varchar(4000),
c_date date,
c_timestamp timestamp
);
--查询字段信息
SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;


-- alter table test_modify alter column c_raw type raw(0);
-- alter table test_modify MODIFY (c_raw raw(199733621));

alter table test_modify alter column c_char type char(0);
alter table test_modify alter column c_char type char(-1);


alter table test_modify alter column c_decimal type decimal(-1);
alter table test_modify alter column c_decimal type decimal(0);
alter table test_modify alter column c_decimal type decimal(1000);
alter table test_modify alter column c_decimal type decimal(1001);

alter table test_modify alter column c_number2 type numeric(-1,0);
alter table test_modify alter column c_number2 type numeric(0,-1);
alter table test_modify alter column c_number2 type numeric(0,0);
alter table test_modify alter column c_number2 type numeric(1000,0);
alter table test_modify alter column c_number2 type numeric(0,1000);
alter table test_modify alter column c_number2 type numeric(1000,1000);
alter table test_modify alter column c_number2 type numeric(1000,1001);
alter table test_modify alter column c_number2 type numeric(1001,1000);

alter table test_modify alter column c_numeric type numeric(-1);
alter table test_modify alter column c_numeric type numeric(0);
alter table test_modify alter column c_numeric type numeric(1000);
alter table test_modify alter column c_numeric type numeric(1001);


--查询字段信息
SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;
drop table if exists test_modify cascade;
