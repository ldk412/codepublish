-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试 SQL 字符串连续语法，成功
SELECT 'first line'
' - next line'
	' - third line'
	AS "Three lines to one";
-- 预期结果：
-- first line - next line - third line