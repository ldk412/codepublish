-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例88：验证 jsonb_populate_recordset 函数对空数组的处理
-- Step1：验证填充空数组到匿名记录类型
SELECT jsonb_populate_recordset(null::record, '[]');
-- 预期结果：返回空的记录集
-- Step2：验证填充空数组到已存在的匿名记录
SELECT jsonb_populate_recordset(row(1,2), '[]');
-- 预期结果：返回空的记录集
-- Step3：验证填充空数组到自定义类型 jbpop
SELECT * FROM jsonb_populate_recordset(NULL::jbpop, '[]') q;
-- 预期结果：返回空的记录集
-- Step4：验证填充空数组到匿名记录类型，并指定字段类型
SELECT * FROM jsonb_populate_recordset(null::record, '[]') AS (x int, y int);
-- 预期结果：返回空的记录集，字段 x 和 y 未被填充

