-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 数组
--空数组，成功
SELECT '[]'::json;

--普通数组，成功
SELECT '[1,2]'::json;

--带尾随逗号的数组，失败
--SELECT '[1,2,]'::json;

--未闭合的数组，失败
--SELECT '[1,2'::json;

--嵌套未闭合的数组，失败
--SELECT '[1,[2]'::json;