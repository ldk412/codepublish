
-- @testpoint: alter table修改列类型为其不能转换的类型，合理报错
-- @owner: jikang


drop table if exists table_alter_010;
create table table_alter_010(
c_id int, c_integer integer,
c_real real,c_float float,
c_decimal decimal(38), c_numeric numeric(38),
c_char char(50) default null, c_varchar varchar(20),
c_date date,c_timestamp timestamp
);

alter table table_alter_010 alter  column c_integer type char(60);
alter table table_alter_010 alter  column c_float type int;
alter table table_alter_010 alter  column c_numeric type char(60);
alter table table_alter_010 alter  column c_date type real;

insert into table_alter_010 values(1,0,3.14,1.0002,3.55555,5,7887.656,0,date_trunc('hour', timestamp  '2001-02-16 20:38:40'),to_timestamp('2019-01-03 14:58:54.000000','YYYY-MM-DD HH24:MI:SS.FFFFFF')
);

--修改成同类型
alter table table_alter_010 alter  column c_integer type char(60);
alter table table_alter_010 alter  column c_float type int;
alter table table_alter_010 alter  column c_numeric type char(100);
alter table table_alter_010 alter  column c_date type real;

insert into table_alter_010 values(1,0,3.14,1.0002,3.55555,5,7887.656,date_trunc('hour', timestamp  '2001-02-16 20:38:40'),to_timestamp('2019-01-03 14:58:54.000000','YYYY-MM-DD HH24:MI:SS.FFFFFF')
);
--修改成其他类型
alter table table_alter_010 alter  column c_integer type int;
alter table table_alter_010 alter  column c_float type char(20);
alter table table_alter_010 alter  column c_numeric type char(60);
alter table table_alter_010 alter  column c_date type date;

insert into table_alter_010 values(1,0,3.14,1.0002,3.55555,5,7887.656,0,date_trunc('hour', timestamp  '2001-02-16 20:38:40'),to_timestamp('2019-01-03 14:58:54.000000','YYYY-MM-DD HH24:MI:SS.FFFFFF')
);

SELECT col_description(a.attrelid,a.attnum) as comment,format_type(a.atttypid,a.atttypmod) as type,a.attname as name, a.attnotnull as notnull
FROM pg_class as c,pg_attribute as a
where c.relname = 'table_alter_010' and a.attrelid = c.oid and a.attnum>0;
drop table if exists table_alter_010;
