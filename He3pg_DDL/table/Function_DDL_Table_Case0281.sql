-- @testpoint: 列存修改字段类型，为raw、blob时合理报错
-- @owner: jikang
drop table if exists test_modify;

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
) ;

--ADD [ COLUMN ] column_name data_type [ compress_mode ] [ COLLATE collation ] [ column_constraint [ ... ] ]
--| MODIFY column_name data_type
--| MODIFY column_name [ CONSTRAINT constraint_name ] NOT NULL [ ENABLE ]
--| MODIFY column_name [ CONSTRAINT constraint_name ] NULL
--修改字段类型
SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;


alter table test_modify alter column c_id type varchar,
    alter column c_integer type varchar(20),
    alter column c_real type varchar;
alter table test_modify alter column c_float type varchar,
    alter c_integer type varchar(20),
    alter c_numeric type varchar;
alter table test_modify alter column c_id type varchar,
    alter c_cdouble type varchar(20),
    alter c_decimal type varchar;
alter table test_modify alter column c_number type varchar,
    alter c_number1 type varchar(20),
    alter c_number2 type varchar;
alter table test_modify alter column c_char type int;
alter table test_modify alter column c_id type int,
    alter c_integer type varchar(20),
    alter c_real type varchar;

SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;

drop table if exists test_modify;
