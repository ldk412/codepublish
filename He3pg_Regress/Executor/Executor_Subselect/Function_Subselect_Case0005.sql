-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试额外括号的语法处理，成功
SELECT * FROM ((SELECT 1 AS x)) ss;