-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 表的字段的名称和类型不匹配复合类型中的定义,合理报错

--step1:创建复合类型; expect:成功
drop type if exists type0296 cascade;
create type type0296 as (c_int int, c_decimal decimal);

--step2:建表; expect:成功
drop table if exists t_table_case0296 cascade;
create table t_table_case0296(
c_int int,
c_decimal decimal(38),
c_char char(50) default null);

--step3:表的字段的名称和类型不匹配复合类型中的定义; expect:合理报错
alter table t_table_case0296 of type0296;

--step4:清理环境; expect:成功
drop type type0296 cascade;
drop table t_table_case0296 cascade;