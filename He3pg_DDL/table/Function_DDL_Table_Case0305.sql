-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 设置一个字段设置存储模式为external，部分字段合理报错

--step1:建表; expect:成功
drop table if exists t_table_case0305 cascade;
create table t_table_case0305(
 c_int integer,
 c_boolean boolean,
 c_decimal decimal(28),
 c_char char(20),
 c_blob blob);

--step2:插入数据; expect:成功
insert into t_table_case0305(c_int) values(1),(2),(10);
insert into t_table_case0305(c_int,c_boolean,c_decimal,c_char,c_blob) values(11,true,10.01,'abc126789','1011111');
insert into t_table_case0305(c_int,c_boolean,c_decimal,c_char,c_blob) values(12,false,-10.01,'abc89a456789a','1010110');

--step3:设置一个字段设置存储模式为external; expect:部分字段合理报错
select attname,attstorage from pg_attribute where attname = 'c_int' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_char' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_boolean' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_blob' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
alter table t_table_case0305 alter column c_int set storage external;
alter table t_table_case0305 alter column c_char set storage external;
alter table t_table_case0305 alter column c_boolean set storage external;
alter table t_table_case0305 alter column c_blob set storage external;
select attname,attstorage from pg_attribute where attname = 'c_int' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_char' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_boolean' and attrelid = (select oid from pg_class where relname = 't_table_case0305');
select attname,attstorage from pg_attribute where attname = 'c_blob' and attrelid = (select oid from pg_class where relname = 't_table_case0305');

--step4:清理环境; expect:成功
drop table t_table_case0305 cascade;
