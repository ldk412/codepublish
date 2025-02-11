-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：测试表函数
-- 设置搜索路径
SET search_path = collate_tests;


--创建返回单列的表函数，成功
CREATE OR REPLACE FUNCTION rngfunc()
RETURNS TABLE(a int)
AS $$ SELECT a FROM generate_series(1,5) a(a) $$ LANGUAGE sql;

--调用表函数，成功
SELECT * FROM rngfunc();

--删除表函数，成功
DROP FUNCTION rngfunc();


--调用表函数，成功
SELECT * FROM rngfunc(3);

--删除表函数，成功
DROP FUNCTION rngfunc(int);