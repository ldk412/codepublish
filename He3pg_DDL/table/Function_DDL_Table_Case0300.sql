-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 设置replica identity值为nothing不记录有关旧行的信息

--step1:建表; expect:成功
drop table if exists t_table_case0300 cascade;
create table t_table_case0300(
 c_int integer ,
 c_boolean boolean,
 c_decimal decimal(28),
 c_char char(20) default null,
 c_blob blob);

--step2:插入数据; expect:成功
insert into t_table_case0300(c_int) values(1),(2),(10);
insert into t_table_case0300(c_int,c_boolean,c_decimal,c_char,c_blob) values(11,true,10.01,'abc126789',rawtohex('1011111')::blob);
insert into t_table_case0300(c_boolean) values(true),(false),(10),(0),(null);
insert into t_table_case0300(c_decimal) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0300(c_char) values('abc12345656789'),('abc89a456789a'),(null);
insert into t_table_case0300(c_blob) values(rawtohex('10101011111')::blob),(rawtohex('101010111111')::blob),(null);

--step3:设置replica identity值为nothing不记录有关旧行的信息; expect:成功
select * from t_table_case0300;
alter table t_table_case0300 replica identity nothing;
update t_table_case0300 set c_int = 300;
select * from t_table_case0300;

--step4:清理环境; expect:成功
drop table t_table_case0300 cascade;
