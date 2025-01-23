-- @testpoint: explain plan语句结合where条件的子查询减法运算
-- @owner: fanfada

--建表
drop table if exists explain_t012;
drop table if exists explain_t012_bak;
create table explain_t012(a int, b int);
create table explain_t012_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select t.a  from explain_t012 t where t.a = (select f1 from explain_t012_bak) - 1;
--删表
drop table explain_t012;
drop table explain_t012_bak;
