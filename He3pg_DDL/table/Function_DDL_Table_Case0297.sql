-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 设置replica identity值为default记录主键的列的旧值

--step1:建表; expect:成功
drop table if exists t_table_case0297 cascade;
create table t_table_case0297(
 c_int integer primary key,
 c_boolean boolean,
 c_decimal decimal(38),
 c_char char(10) default null);

--step2:插入数据; expect:成功
insert into t_table_case0297(c_int) values(1),(2),(3);
insert into t_table_case0297(c_int,c_boolean,c_decimal,c_char) values(11,true,10.01,'abc126789');

--step3:设置replica identity值为default记录主键的列的旧值; expect:成功
alter table t_table_case0297 replica identity default;
insert into t_table_case0297(c_int) values(20),(30),(40);
select * from t_table_case0297;

--step4:清理环境; expect:成功
drop table t_table_case0297 cascade;
