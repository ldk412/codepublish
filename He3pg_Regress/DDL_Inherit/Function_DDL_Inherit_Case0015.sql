-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--15：验证继承表的约束和继承行为（父表约束添加和删除）
drop table if exists p1 cascade;
drop table if exists p2 cascade;
create table p1(f1 int);
create table p2(f2 int);
create table c1(f3 int) inherits(p1,p2);
insert into c1 values(1,-1,2);
alter table p2 add constraint cc check (f2>0);  -- fail预期失败
alter table p2 add check (f2>0);  -- check it without a name, too预期失败
delete from c1;
insert into c1 values(1,1,2);
alter table p2 add check (f2>0);
insert into c1 values(1,-1,2);  -- fail预期失败
create table c2(f3 int) inherits(p1,p2);
\d c2
create table c3 (f4 int) inherits(c1,c2);
\d c3
drop table p1 cascade;
drop table p2 cascade;