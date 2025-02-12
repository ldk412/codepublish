-- @testpoint: Regress, Function, DDL_strings
-- @owner:jiamin
-- 测试非法的字符串连续语法，失败
SELECT 'first line'
' - next line' /* this comment is not allowed here */
' - third line'
	AS "Illegal comment within continuation";
-- ERROR: syntax error at or near "' - third line'"