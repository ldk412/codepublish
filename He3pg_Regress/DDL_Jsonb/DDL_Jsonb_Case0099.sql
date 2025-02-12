-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例99：验证jsonb的键值对提取功能
-- Step1: 统计所有键的出现次数
SELECT count(*) FROM (SELECT (jsonb_each(j)).key FROM testjsonb) AS wow;
-- 预期结果：返回所有键的出现次数
-- Step2: 统计每个键的出现次数并按次数降序排列
SELECT key, count(*) FROM (SELECT (jsonb_each(j)).key FROM testjsonb) AS wow GROUP BY key ORDER BY count DESC, key;
-- 预期结果：返回每个键的出现次数并按次数降序排列

