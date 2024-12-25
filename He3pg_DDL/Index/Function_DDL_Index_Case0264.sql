--

-- @testpoint: 字段有唯一约束的列存表修改字段类型

--step1:创建schema expect:成功
drop schema if exists s_column_pk_unique_0264;
create schema s_column_pk_unique_0264;

--step2:建列存表 expect:成功
drop table if exists s_column_pk_unique_0264.t_column_pk_unique_0264;
create table s_column_pk_unique_0264.t_column_pk_unique_0264(col01 smallint primary key, col02 integer unique, col03 bigint) with(orientation=column);

--step3:修改字段类型 expect:成功
alter table s_column_pk_unique_0264.t_column_pk_unique_0264 alter col01 type int;
alter table s_column_pk_unique_0264.t_column_pk_unique_0264 alter col02 type smallint;
alter table s_column_pk_unique_0264.t_column_pk_unique_0264 alter col03 type smallint;

--step4:清理环境 expect:成功
drop schema if exists s_column_pk_unique_0264 cascade;