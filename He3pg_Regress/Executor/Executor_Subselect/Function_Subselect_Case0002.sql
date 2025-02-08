-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 简单子查询，成功
SELECT 1 AS zero WHERE 1 NOT IN (SELECT 1);