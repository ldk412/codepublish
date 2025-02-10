-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例19：测试 ORDER BY 选项（降序，NULLS LAST），成功
SELECT * FROM foo ORDER BY f1 DESC NULLS LAST;
-- 预期结果：返回按 f1 降序排序的结果，NULL 值在后

