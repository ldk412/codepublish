-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例132：验证jsonb数据类型与tsvector的转换
-- 用例描述：验证jsonb数据类型与tsvector的转换是否正确处理不同类型的jsonb数据
-- Step1：将jsonb数据转换为tsvector
select to_tsvector('{"a": "aaa bbb ddd ccc", "b": ["eee fff ggg"], "c": {"d": "hhh iii"}}'::jsonb);
-- 预期结果：返回tsvector，包含所有文本内容
-- Step2：使用配置将jsonb数据转换为tsvector
select to_tsvector('simple', '{"a": "aaa bbb ddd ccc", "b": ["eee fff ggg"], "c": {"d": "hhh iii"}}'::jsonb);
-- 预期结果：返回tsvector，包含所有文本内容
-- Step3：使用配置和停用词将jsonb数据转换为tsvector
select to_tsvector('english', '{"a": "aaa in bbb ddd ccc", "b": ["the eee fff ggg"], "c": {"d": "hhh. iii"}}'::jsonb);
-- 预期结果：返回tsvector，包含所有文本内容，停用词被忽略
-- Step4：将包含数字值的jsonb数据转换为tsvector
select to_tsvector('english', '{"a": "aaa in bbb ddd ccc", "b": 123, "c": 456}'::jsonb);
-- 预期结果：返回tsvector，包含所有文本内容，数字值被忽略
-- Step5：将jsonb数据转换为tsvector（使用jsonb_to_tsvector）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"all"');
-- 预期结果：返回tsvector，包含所有文本内容，忽略其他类型的值
-- Step6：将jsonb数据转换为tsvector（使用jsonb_to_tsvector，指定键）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"key"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
-- Step7：将jsonb数据转换为tsvector（使用jsonb_to_tsvector，指定字符串）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"string"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
-- Step8：将jsonb数据转换为tsvector（使用jsonb_to_tsvector，指定数字）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"numeric"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
-- Step9：将jsonb数据转换为tsvector（使用jsonb_to_tsvector，指定布尔值）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"boolean"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
-- Step10：将jsonb数据转换为tsvector（使用jsonb_to_tsvector，指定多个键）
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '["string", "numeric"]');
-- 预期结果：返回tsvector，包含键"a"的文本内容

