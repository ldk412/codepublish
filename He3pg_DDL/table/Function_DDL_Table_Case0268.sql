-- @testpoint: 修改所有列的数据类型为 clob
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
-- c_clob clob,
-- c_raw raw(20),
-- c_blob blob,
c_date date,
c_timestamp timestamp
);
--查询字段信息
SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;

-- alter table test_modify MODIFY(C_ID clob,C_INTEGER clob,C_REAL clob,C_FLOAT clob,C_CDOUBLE clob,C_DECIMAL clob,C_NUMBER clob,C_NUMBER1 clob,C_NUMBER2 clob,C_NUMERIC clob,C_CHAR clob,C_VARCHAR clob,C_VARCHAR2 clob,C_DATE clob,C_TIMESTAMP clob);
alter table test_modify alter column c_id type clob;
--查询字段信息
SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'test_modify' and a.attrelid = c.oid and a.attnum>0;

drop table if exists test_modify cascade;
