-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例12：验证JSONB中的null值
-- 用例描述：验证JSONB中的null值的处理
-- Step1：验证null值的提取
SELECT (test_json->'field3') IS NULL AS expect_false FROM test_jsonb WHERE json_type = 'object';
SELECT (test_json->>'field3') IS NULL AS expect_true FROM test_jsonb WHERE json_type = 'object';
SELECT (test_json->3) IS NULL AS expect_false FROM test_jsonb WHERE json_type = 'array';
SELECT (test_json->>3) IS NULL AS expect_true FROM test_jsonb WHERE json_type = 'array';

