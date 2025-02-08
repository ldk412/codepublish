-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试额外括号的语法处理，成功
SELECT (((SELECT 2)) UNION SELECT 2);