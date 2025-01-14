-- @owner: cr13
-- @date: 2023-02-16
-- @testpoint: 创建列存表,分别以字段约束和表级约束给主键/唯一约束指定deferrable/not deferrable,合理报错

--step1:建表1,以表级约束给主键指定deferrable expect:合理报错
drop table if exists t_ddl_constraints_0321_01;
create table t_ddl_constraints_0321_01(col01 int primary key deferrable initially deferred ) with (orientation ＝column);

--step2:建表2,以字段约束给主键指定deferrable expect:合理报错
drop table if exists t_ddl_constraints_0321_02;
create table t_ddl_constraints_0321_02(col01 int, primary key (col01) deferrable initially deferred) with (orientation ＝column);