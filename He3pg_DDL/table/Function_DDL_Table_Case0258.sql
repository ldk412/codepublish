-- @testpoint: alter_table_modify 建表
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
drop table if exists test_modify cascade;
