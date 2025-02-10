-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例133：验证jsonb_to_tsvector的多次调用
-- 用例描述：验证jsonb_to_tsvector函数的多次调用是否返回一致的结果
-- Step1：多次调用jsonb_to_tsvector
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"all"');
-- 预期结果：返回tsvector，包含所有文本内容
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"key"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"string"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"numeric"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '"boolean"');
-- 预期结果：返回tsvector，包含键"a"的文本内容
select jsonb_to_tsvector('english', '{"a": "aaa in bbb", "b": 123, "c": 456, "d": true, "f": false, "g": null}'::jsonb, '["string", "numeric"]');
-- 预期结果：返回tsvector，包含键"a"的文本内容

