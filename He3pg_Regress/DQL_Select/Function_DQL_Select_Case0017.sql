-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例17：测试 ORDER BY 选项（NULLS FIRST），成功
SELECT * FROM foo ORDER BY f1 NULLS FIRST;
-- 预期结果：返回按 f1 升序排序的结果，NULL 值在前

