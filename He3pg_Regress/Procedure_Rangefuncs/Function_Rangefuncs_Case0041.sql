-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：创建带有多个 OUT 参数的函数
-- 设置搜索路径
SET search_path = collate_tests;



--创建带有多个 OUT 参数的函数，成功
CREATE OR REPLACE FUNCTION rngfuncr(in f1 int, out f2 int, out f3 text)
AS $$select $1-1, $1::text || 'z'$$ LANGUAGE sql;


--以表的形式调用函数，成功
SELECT * FROM rngfuncr(42);

--为函数调用结果指定别名，成功
SELECT * FROM rngfuncr(42) AS p(a,b);