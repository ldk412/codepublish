-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 字符串
--空字符串，成功
SELECT '""'::json;

--单引号字符串，失败（单引号不被允许）
--SELECT $$''$$::json;

--普通字符串，成功
SELECT '"abc"'::json;

--未闭合的引号，失败
--SELECT '"abc'::json;

--未转义的换行符，失败
--SELECT '"abc
def"'::json;

