-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例26：验证JSONB数组中元素的存在性
-- 用例描述：验证JSONB数组中元素的存在性，包括数组元素作为键的行为
-- Step1: 创建testjsonb
CREATE TABLE testjsonb (
                           id SERIAL PRIMARY KEY,
                           j JSONB
);
INSERT INTO testjsonb (j) VALUES
                              ('{"array": ["foo", "bar", 5]}'),
                              ('{"array": ["baz", "qux", 10]}'),
                              ('{"array": ["bar", "quux", 15]}'),
                              ('{"array": ["corge", "grault", 20]}');
-- Step2：验证数组中是否存在字符串元素
SELECT count(*) FROM testjsonb WHERE j->'array' ? 'bar'; -- 预期结果：返回非零值，表示数组中存在字符串 'bar'
-- Step3：验证数组中是否存在数字元素（类型敏感）
SELECT count(*) FROM testjsonb WHERE j->'array' ? '5'::text; -- 预期结果：返回 `0`，表示数组中不存在字符串 '5'（类型敏感）
-- Step4：验证数组中是否包含标量值
SELECT count(*) FROM testjsonb WHERE j->'array' @> '5'::jsonb; -- 预期结果：返回非零值，表示数组中包含标量值 '5'

