-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：创建带有 INOUT 参数的函数
-- 设置搜索路径
SET search_path = collate_tests;


--创建带有 INOUT 参数的函数，成功
CREATE OR REPLACE FUNCTION rngfuncb(in f1 int, inout f2 int, out f3 text)
AS $$select $2-1, $1::text || 'z'$$ LANGUAGE sql;


--以表的形式调用函数，成功
SELECT * FROM rngfuncb(42, 99);

--为函数调用结果指定别名，成功
SELECT * FROM rngfuncb(42, 99) AS p(a,b);