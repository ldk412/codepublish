-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例112：验证jsonb的拼接操作
-- 用例描述：验证jsonb的拼接操作是否正确处理对象和数组
-- Step1：拼接两个jsonb对象，测试字段覆盖
select '{"aa":1 , "b":2, "cq":3}'::jsonb || '{"cq":"l", "b":"g", "fg":false}';
-- 预期结果：返回{"aa":1, "b":"g", "cq":"l", "fg":false}
-- Step2：拼接两个jsonb对象，测试字段添加
select '{"aa":1 , "b":2, "cq":3}'::jsonb || '{"aq":"l"}';
-- 预期结果：返回{"aa":1, "b":2, "cq":3, "aq":"l"}
-- Step3：拼接两个jsonb对象，测试字段覆盖
select '{"aa":1 , "b":2, "cq":3}'::jsonb || '{"aa":"l"}';
-- 预期结果：返回{"aa":"l", "b":2, "cq":3}
-- Step4：拼接两个jsonb对象，测试空对象
select '{"aa":1 , "b":2, "cq":3}'::jsonb || '{}';
-- 预期结果：返回{"aa":1, "b":2, "cq":3}

