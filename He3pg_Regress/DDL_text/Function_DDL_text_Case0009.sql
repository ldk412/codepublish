-- @testpoint: Regress, Function, DDL_text
-- @owner:jiamin
-- 测试隐式类型转换在字符串连接中失败的情况，预期失败
select 3 || 4.0;
-- ERROR: operator does not exist: integer || numeric