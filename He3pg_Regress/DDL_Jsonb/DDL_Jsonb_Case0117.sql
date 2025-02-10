-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例117：验证jsonb对象的拼接操作
-- 用例描述：验证jsonb对象的拼接操作是否正确处理不同类型的jsonb数据
-- Step1：拼接两个对象
select '{}'::jsonb || '{"cq":"l", "b":"g", "fg":false}';
-- 预期结果：返回{"cq":"l", "b":"g", "fg":false}

