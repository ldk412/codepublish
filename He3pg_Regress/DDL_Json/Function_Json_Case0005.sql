-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 其他类型
--布尔值 true，成功
SELECT 'true'::json;

--布尔值 false，成功
SELECT 'false'::json;

--null 值，成功
SELECT 'null'::json;

--带额外空格的布尔值，成功
SELECT ' true '::json;

--多个值，失败
--SELECT 'true false'::json;

--带逗号的多个值，失败
--SELECT 'true, false'::json;

--非法关键字，失败
--SELECT 'truf'::json;

--非法关键字，失败
--SELECT 'trues'::json;

--空值，失败
--SELECT ''::json;

--纯空格，失败
--SELECT '    '::json;