-- @owner: cr13
-- @date: 2023-02-15
-- @testpoint: 不同schema创建相同名称的表

--step1:创建schema expect:成功
drop schema if exists s_ddl_table_0319 cascade;
create schema s_ddl_table_0319;

--step2:public和新的schema上创建相同的表 expect:成功
drop table if exists public.t_ddl_table_0319;
create table public.t_ddl_table_0319(col int);
drop table if exists s_ddl_table_0319.t_ddl_table_0319;
create table s_ddl_table_0319.t_ddl_table_0319(col int);

--step3:清理环境 expect:成功
drop schema if exists s_ddl_table_0319 cascade;
drop table if exists public.t_ddl_table_0319;