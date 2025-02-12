-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例100：验证jsonb的排序和哈希聚合功能
-- Step1: 统计testjsonb表中不同jsonb值的数量
SELECT count(distinct j) FROM testjsonb;
-- 预期结果：返回testjsonb表中不同jsonb值的数量
-- Step2: 禁用哈希聚合，统计联合查询后分组的记录数
SET enable_hashagg = off;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step3: 启用哈希聚合，统计联合查询后分组的记录数
SET enable_hashagg = on;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step4: 禁用排序，统计联合查询后分组的记录数
SET enable_sort = off;
SELECT count(*) FROM (SELECT j FROM (SELECT * FROM testjsonb UNION ALL SELECT * FROM testjsonb) js GROUP BY j) js2;
-- 预期结果：返回联合查询后分组的记录数
-- Step5: 测试distinct操作
SELECT distinct * FROM (values (jsonb '{}' || ''::text),('{}')) v(j);
-- 预期结果：返回distinct后的jsonb值
-- Step6: 恢复默认的哈希聚合和排序设置
RESET enable_hashagg;
RESET enable_sort;
-- 预期结果：恢复默认设置

