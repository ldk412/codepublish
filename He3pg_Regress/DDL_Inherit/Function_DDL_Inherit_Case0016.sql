-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--16：验证继承表的列添加和约束添加
drop table if exists pp1 cascade;
create table pp1 (f1 int);
create table cc1 (f2 text, f3 int) inherits (pp1);
alter table pp1 add column a1 int check (a1 > 0);
\d cc1;
create table cc2(f4 float) inherits(pp1,cc1);
\d cc2;
alter table pp1 add column a2 int check (a2 > 0);
\d cc2;
drop table pp1 cascade;