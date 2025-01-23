-- @owner: jikang
-- @testpoint: alter table修改列类型，列不存在时合理报错
DROP TABLE IF EXISTS table_alter_013;
create table table_alter_013(
c_id int,
c_integer integer,
c_real real,
c_float float,
c_decimal decimal(38),
c_numeric numeric(38),
c_char char(50) default null,
c_varchar varchar(20),
c_date date,
c_timestamp timestamp
);
create index table_alter_013_idx2 on table_alter_013(c_integer);
create index table_alter_013_idx3 on table_alter_013(c_varchar);
create index table_alter_013_idx4 on table_alter_013(c_char);
create index table_alter_013_idx5 on table_alter_013(c_timestamp);
create index table_alter_013_idx6 on table_alter_013(c_id,c_integer,c_varchar);
create index table_alter_013_idx7 on table_alter_013(c_id,c_varchar,c_char,c_timestamp);
alter table table_alter_013 add  CONSTRAINT table_alter_013_pk PRIMARY KEY (c_id);
alter table table_alter_013 alter column c_id type char(20);
alter table table_alter_013 alter column c_varchar type char(80);
alter table table_alter_013 alter column c_id type char(20);
alter table table_alter_013 alter c_char set default 50;
alter table table_alter_013 alter column c_varchar type char(80);
insert into table_alter_013 values('1',0,3.14,1.0002,3.55555,5,7887.656,0,date_trunc('hour', timestamp  '2001-02-16 20:38:40'),to_timestamp('2019-01-03 14:58:54.000000','YYYY-MM-DD HH24:MI:SS.FFFFFF')
);
alter table table_alter_013 alter column c_id type int;
alter table table_alter_013 alter column c_varchar type float8,
    alter column c_numeric type date;
drop table table_alter_013;

