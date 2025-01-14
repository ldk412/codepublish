-- @owner: zou_jialiang050
-- @date: 2024-08-06
-- @testpoint: 同一事务中同时操作不同存储方式的对象

--step1:建表; expect:成功
drop table if exists t_table_case0309_1 cascade;
create table t_table_case0309_1(
 c_id integer,
 c_boolean boolean,
 c_integer integer,
 c_bigint bigint,
 c_real real,
 c_decimal decimal(38),
 c_number number(38),
 c_char char(50) default null,
 c_varchar varchar(50),
 c_clob clob,
 c_binary bytea,
 c_blob blob,
 c_datetime date,
 c_timestamp timestamp,
 c_interval interval day to second);
 
drop table if exists t_table_case0309_2 cascade;
create table t_table_case0309_2(
 c_id integer,
 c_boolean boolean,
 c_integer integer,
 c_bigint bigint,
 c_real real,
 c_decimal decimal(38),
 c_number number(38),
 c_char char(50) default null,
 c_varchar varchar(50),
 c_clob clob,
 c_binary bytea,
 c_datetime date,
 c_timestamp timestamp,
 c_interval interval day to second)WITH (ORIENTATION = COLUMN);

--step2:同一事务中同时操作不同存储方式的对象; expect:成功
START TRANSACTION;
insert into t_table_case0309_1(c_id) values(1),(2),(10),(20),(32);
insert into t_table_case0309_1(c_boolean) values(true),(false),(10),(0),(null);
insert into t_table_case0309_1(c_integer) values(-100),(100),(-2147483648),(2147483647),(null);
insert into t_table_case0309_1(c_bigint) values(-100),(100),(-9223372036854775808),(9223372036854775807),(null);
insert into t_table_case0309_1(c_real) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0309_1(c_decimal) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0309_1(c_char) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_1(c_varchar) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_1(c_clob) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_1(c_binary) values('1010101111111111111111111111111111111111111111'),('10101011111111111111111111111111111111111111'),(null);
insert into t_table_case0309_1(c_blob) values('1010101111111111111111111111111111111111111111'),('10101011111111111111111111111111111111111111'),(null);
insert into t_table_case0309_1(c_datetime) values(to_date('2018-06-28 13:14:15', 'yyyy-mm-dd hh24:mi:ss')),(to_date('2018-jun-28 01:14:15', 'yyyy-mon-dd hh:mi:ss')),(null);
insert into t_table_case0309_1(c_timestamp) values(to_date('2018-06-28 13:14:15', 'yyyy-mm-dd hh24:mi:ss')),(to_date('2018-jun-28 01:14:15', 'yyyy-mon-dd hh:mi:ss')),(null);
insert into t_table_case0309_1(c_interval) values('12 12:3:4.1234'),(null);
insert into t_table_case0309_2(c_id) values(1),(2),(10),(20),(32);
insert into t_table_case0309_2(c_boolean) values(true),(false),(10),(0),(null);
insert into t_table_case0309_2(c_integer) values(-100),(100),(-2147483648),(2147483647),(null);
insert into t_table_case0309_2(c_bigint) values(-100),(100),(-9223372036854775808),(9223372036854775807),(null);
insert into t_table_case0309_2(c_real) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0309_2(c_decimal) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0309_2(c_char) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_2(c_varchar) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_2(c_clob) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);
insert into t_table_case0309_2(c_binary) values('1010101111111111111111111111111111111111111111'),('10101011111111111111111111111111111111111111'),(null);
insert into t_table_case0309_2(c_datetime) values(to_date('2018-06-28 13:14:15', 'yyyy-mm-dd hh24:mi:ss')),(to_date('2018-jun-28 01:14:15', 'yyyy-mon-dd hh:mi:ss')),(null);
insert into t_table_case0309_2(c_timestamp) values(to_date('2018-06-28 13:14:15', 'yyyy-mm-dd hh24:mi:ss')),(to_date('2018-jun-28 01:14:15', 'yyyy-mon-dd hh:mi:ss')),(null);
insert into t_table_case0309_2(c_interval) values('12 12:3:4.1234'),(null);
select * from t_table_case0309_1;
select * from t_table_case0309_2;
update t_table_case0309_1 set c_id = 1111;
update t_table_case0309_2 set c_id = 2222;
select c_id from t_table_case0309_1;
select c_id from t_table_case0309_2;
DELETE FROM t_table_case0309_1;
TRUNCATE TABLE t_table_case0309_2;
COMMIT;

--step3:清理环境; expect:成功
drop table t_table_case0309_1 cascade;
drop table t_table_case0309_2 cascade;