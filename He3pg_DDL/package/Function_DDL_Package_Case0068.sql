-- @owner: opentestcase004
-- @date: 2023-01-09
-- @testpoint: drop type字段后,创建引用type的package

--step1:创建type expect:成功
drop type if exists t_ddl_package_0068_01;
drop type if exists t_ddl_package_0068_02;
drop type if exists t_ddl_package_0068_03;
create type t_ddl_package_0068_01 as (
 RET_CODE varchar2 (6 ),
 RET_MSG varchar2 (512 ));
create type t_ddl_package_0068_02 as table of t_ddl_package_0068_01;
create type t_ddl_package_0068_03 
as (
 RET t_ddl_package_0068_02
);

--step2:删除type expect:成功
drop type t_ddl_package_0068_02 cascade;

--step3:创建domain expect:成功
create domain t_ddl_package_0068_02 as t_ddl_package_0068_01[];

--step4:创建package expect:成功
create or replace package t_ddl_package_0068_03 is 
function self(RET t_ddl_package_0068_02 ) return t_ddl_package_0068_03;
function getRet(self t_ddl_package_0068_03) return t_ddl_package_0068_02;
end t_ddl_package_0068_03;
/
create or replace package body t_ddl_package_0068_03 is
function self(RET t_ddl_package_0068_02 ) return t_ddl_package_0068_03 is
val t_ddl_package_0068_03;
begin
 val:=t_ddl_package_0068_03(RET);
return val;
end;
function getRet(self t_ddl_package_0068_03) return t_ddl_package_0068_02 is
begin
 return self.RET;
end;
end t_ddl_package_0068_03;
/

--step5:清理环境 expect:成功
drop type t_ddl_package_0068_01 cascade;
drop type t_ddl_package_0068_03 cascade;
drop package t_ddl_package_0068_03;