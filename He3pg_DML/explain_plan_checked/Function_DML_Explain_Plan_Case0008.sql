-- @testpoint: where条件子查询与其他运算结合使用
-- @owner: fanfada

--建表
drop table if exists explain_t008;
drop table if exists explain_t008_bak;
create table explain_t008(a int, b int);
create table explain_t008_bak(f1 int,f2 int);
--使用explain plan语句，返回EXPLAIN SUCCESS
explain select * from explain_t008 where A = 1 + (select f1 from explain_t008_bak);
--删表
drop table explain_t008;
drop table explain_t008_bak;
