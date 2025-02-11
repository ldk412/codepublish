-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 replace 函数，成功
SELECT replace('yabadoo', 'bad', '') AS "yaoo";
-- 预期结果：
-- yaoo