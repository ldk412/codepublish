-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 replace 函数，成功
SELECT replace('yabadabadoo', 'ba', '123') AS "ya123da123doo";
-- 预期结果：
-- ya123da123doo
