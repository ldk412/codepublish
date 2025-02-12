-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 测试错误用例 - 无效对象类型，失败
SELECT pg_get_object_address('stone', '{}', '{}');
-- 预期结果- ERROR:  unrecognized object type "stone"
