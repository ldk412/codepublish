-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：测试多态 OUT 参数
-- 设置搜索路径
SET search_path = collate_tests;


--创建带有多态 OUT 参数的函数，成功
CREATE FUNCTION dup (f1 anyelement, f2 out anyelement, f3 out anyarray)
AS 'select $1, array[$1,$1]' LANGUAGE sql;

--调用函数，成功
SELECT dup(22);

--调用函数，成功
SELECT dup('xyz'::text);

--以表的形式调用函数，成功
SELECT * FROM dup('xyz'::text);

