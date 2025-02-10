-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 测试错误用例 - 名称或参数列表包含空值，失败
SELECT pg_get_object_address('table', '{NULL}', '{}');
-- 预期结果- ERROR:  name or argument lists may not contain nulls
