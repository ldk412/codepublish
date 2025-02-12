-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例97：验证jsonb数组元素的索引功能
-- Step1: 创建GIN索引用于数组元素的查询
CREATE INDEX jidx_array ON testjsonb USING gin((j->'array'));
-- 预期结果：成功创建GIN索引
-- Step2: 查询数组中包含特定元素的记录数
SELECT count(*) FROM testjsonb WHERE j->'array' ? 'bar';
-- 预期结果：返回符合条件的记录数
-- Step3: 验证类型敏感的数组元素查询
SELECT count(*) FROM testjsonb WHERE j->'array' ? '5'::text;
-- 预期结果：返回0，因为数组中没有字符串类型的'5'
-- Step4: 验证数组中包含特定标量值的记录数
SELECT count(*) FROM testjsonb WHERE j->'array' @> '5'::jsonb;
-- 预期结果：返回符合条件的记录数

