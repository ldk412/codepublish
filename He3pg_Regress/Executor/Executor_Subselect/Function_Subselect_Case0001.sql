-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 简单子查询，成功
SELECT 1 AS one WHERE 1 IN (SELECT 1);