-- @owner: opentestcase004
-- @date: 2023-01-09
-- @testpoint: 在procedure中创建自定义类型

--step1:在procedure中创建自定义类型 expect:成功
create or replace procedure p_ddl_package_0070()  as
begin
	create type t_ddl_package_0070 as (
 RET_CODE varchar2 (6),
 RET_MSG varchar2 (512));
end;
/

--step2:调用存储过程 expect:成功
call p_ddl_package_0070();

--step3:使用新建自定义类型建表 expect:成功
drop table if exists ta_ddl_package_0070;
create table ta_ddl_package_0070 (id int, c_type t_ddl_package_0070);

--step4:清理环境 expect:成功
drop procedure p_ddl_package_0070;
drop type t_ddl_package_0070 cascade;
drop table ta_ddl_package_0070 cascade;