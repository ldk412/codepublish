-- @owner: cr13
-- @date: 2023-04-14
-- @testpoint: 数值类型（numeric、decimal、largeserial）,字符类型,时间类型（time with time zone、interval）指定compress_mode为DELTA,创建列存表,合理报错

--step1:创建列存表,使用不支持数据类型指定delta expect:合理报错
drop table if exists t_ddl_table_0336_01,t_ddl_table_0336_02,t_ddl_table_0336_03,t_ddl_table_0336_04,t_ddl_table_0336_05,t_ddl_table_0336_06,t_ddl_table_0336_07;
create table t_ddl_table_0336_01(c_decimal decimal delta unique not null)with(orientation=column);
create table t_ddl_table_0336_02(c_numeric numeric delta unique not null)with(orientation=column);
create table t_ddl_table_0336_03(c_largeserial largeserial delta unique not null)with(orientation=column);
create table t_ddl_table_0336_04(c_nvarchar nvarchar delta unique not null)with(orientation=column);
create table t_ddl_table_0336_05(c_time_with_time_zone time with time zone delta unique not null)with(orientation=column);
create table t_ddl_table_0336_06(c_interval interval delta unique not null)with(orientation=column);
create table t_ddl_table_0336_07(c_clob clob delta unique not null)with(orientation=column);