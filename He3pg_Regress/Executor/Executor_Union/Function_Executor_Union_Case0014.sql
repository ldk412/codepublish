-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 检查空 SELECT 列表的行为，预期成功
SELECT UNION SELECT;
SELECT INTERSECT SELECT;
SELECT EXCEPT SELECT;