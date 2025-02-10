-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gdesc 命令（语法错误）
SELECT 1 + \gdesc
-- 预期结果：失败，提示 syntax error at end of input