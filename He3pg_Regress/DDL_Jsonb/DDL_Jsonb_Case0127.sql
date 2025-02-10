-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例127：验证jsonb删除操作的边界条件
-- 用例描述：验证jsonb删除操作在空结构和错误条件下的行为
-- Step1：从字符串中删除键（错误）
select '"a"'::jsonb - 'a';
-- 预期结果：返回错误，因为字符串类型不支持键删除操作
-- Step2：从空对象中删除键
select '{}'::jsonb - 'a';
-- 预期结果：返回空对象{}
-- Step3：从空数组中删除键
select '[]'::jsonb - 'a';
-- 预期结果：返回空数组[]
-- Step4：从字符串中删除数组索引（错误）
select '"a"'::jsonb - 1;
-- 预期结果：返回错误，因为字符串类型不支持数组索引删除操作
-- Step5：从空对象中删除数组索引（错误）
select '{}'::jsonb - 1;
-- 预期结果：返回错误，因为对象类型不支持数组索引删除操作
-- Step6：从空数组中删除数组索引
select '[]'::jsonb - 1;
-- 预期结果：返回空数组[]
-- Step7：从字符串中删除路径（错误）
select '"a"'::jsonb #- '{a}';
-- 预期结果：返回错误，因为字符串类型不支持路径删除操作
-- Step8：从空对象中删除路径
select '{}'::jsonb #- '{a}';
-- 预期结果：返回空对象{}
-- Step9：从空数组中删除路径
select '[]'::jsonb #- '{a}';
-- 预期结果：返回空数组[]
-- Step10：使用jsonb_set设置字符串的键值（错误）
select jsonb_set('"a"','{a}','"b"');
-- 预期结果：返回错误，因为字符串类型不支持键值设置操作
-- Step11：使用jsonb_set设置空对象的键值
select jsonb_set('{}','{a}','"b"', false);
-- 预期结果：返回{"a":"b"}
-- Step12：使用jsonb_set设置空数组的索引值
select jsonb_set('[]','{1}','"b"', false);
-- 预期结果：返回["b"]
-- Step13：使用jsonb_set设置数组的元素值
select jsonb_set('[{"f1":1,"f2":null},2,null,3]', '{0}','[2,3,4]', false);
-- 预期结果：返回[{"f1":1,"f2":null},2,null,3]，因为索引0的值被替换为[2,3,4]

