-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 设置字段是否允许null值或者拒绝null值,当插入的数据违反约束时合理报错

--step1:建表; expect:成功
drop table if exists t_table_case0301 cascade;
create table t_table_case0301(
 c_int integer,
 c_boolean boolean,
 c_decimal decimal(28),
 c_char char(20),
 c_blob blob);

--step2:插入数据; expect:成功
insert into t_table_case0301(c_int) values(1),(2),(10);
insert into t_table_case0301(c_int,c_boolean,c_decimal,c_char,c_blob) values(11,true,10.01,'abc126789',rawtohex('1011111')::blob);
insert into t_table_case0301(c_int,c_boolean,c_decimal,c_char,c_blob) values(12,false,-10.01,'abc89a456789a',rawtohex('1010110')::blob);

--step3:设置字段不为null值; expect:成功
select * from t_table_case0301;
alter table t_table_case0301 alter column c_int set not null;

--step4:插入数据验证; expect:合理报错
insert into t_table_case0301(c_int,c_boolean,c_decimal,c_char,c_blob) values(null,false,-10.01,'abc89a456789a',rawtohex('1010110')::blob);

--step5:设置字段为null值; expect:成功
alter table t_table_case0301 alter column c_int drop  not null;

--step6:插入数据验证; expect:插入成功
insert into t_table_case0301(c_int,c_boolean,c_decimal,c_char,c_blob) values(null,false,-10.01,'abc89a456789a',rawtohex('1010110')::blob);

--step7:清理环境; expect:成功
drop table t_table_case0301 cascade;
