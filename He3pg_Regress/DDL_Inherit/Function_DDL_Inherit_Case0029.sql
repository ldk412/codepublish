-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--29：验证继承表的常量NULL约束
drop table if exists  cnullparent cascade;
create table cnullparent (f1 int);
create table cnullchild (check (f1 = 1 or f1 = null)) inherits(cnullparent);
insert into cnullchild values(1);
insert into cnullchild values(2);
insert into cnullchild values(null);
select * from cnullparent;
select * from cnullparent where f1 = 2;
drop table cnullparent cascade;