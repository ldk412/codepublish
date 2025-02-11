-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 数字
--整数，成功
SELECT '1'::json;

--整数零，成功
SELECT '0'::json;

--以零开头的数字，失败（不符合 JSON 规范）
--SELECT '01'::json;

--小数，成功
SELECT '0.1'::json;

--大整数，成功
SELECT '9223372036854775808'::json;

--科学计数法，成功
SELECT '1e100'::json;

--带小数的科学计数法，成功
SELECT '1.3e100'::json;

--非法的数字格式，失败
--SELECT '1f2'::json;

--非法的数字格式，失败
--SELECT '0.x1'::json;

--非法的科学计数法，失败
--SELECT '1.3ex100'::json;