-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 测试数组子查询，成功
SELECT (((SELECT ARRAY[1,2,3])))[3];