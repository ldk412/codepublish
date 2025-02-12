-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试扩展的正则表达式功能，成功

SELECT SUBSTRING('abcdefg' FROM 'b(.*)f') AS "cde";
-- 预期结果：
-- cde