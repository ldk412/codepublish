-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：测试 SQL 函数与 RETURNING
-- 设置搜索路径
SET search_path = collate_tests;


--创建临时表，成功
create temp table tt(f1 serial, data text);

--创建带有 RETURNING 的函数，成功
create function insert_tt(text) returns int as
$$ insert into tt(data) values($1) returning f1 $$
language sql;

--调用函数，成功
select insert_tt('foo');

--修改函数，返回多行，成功
create or replace function insert_tt(text) returns int as
$$ insert into tt(data) values($1),($1||$1) returning f1 $$
language sql;

--调用函数，成功
select insert_tt('fool');