-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--6：验证继承表的更新操作（带子查询）
drop table if exists some_tab cascade;
drop table if exists some_tab_child cascade;
create table some_tab (a int, b int);
create table some_tab_child () inherits (some_tab);
insert into some_tab_child values(1,2);

explain (verbose, costs off)
update some_tab set a = a + 1 where false;
update some_tab set a = a + 1 where false;
explain (verbose, costs off)
update some_tab set a = a + 1 where false returning b, a;
update some_tab set a = a + 1 where false returning b, a;
table some_tab;

drop table some_tab cascade;