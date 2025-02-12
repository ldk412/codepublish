-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 测试错误用例 - 名称列表长度不足，失败
SELECT pg_get_object_address('table', '{}', '{}');
-- 预期结果- ERROR:  name list length must be at least 1