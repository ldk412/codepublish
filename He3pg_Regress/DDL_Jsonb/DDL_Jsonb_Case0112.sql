-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例112：验证jsonb_concat函数的合并行为
-- 用例描述：验证jsonb_concat函数是否正确合并两个jsonb对象
-- Step1：合并两个jsonb对象
select jsonb_concat('{"d": "test", "a": [1, 2]}', '{"g": "test2", "c": {"c1":1, "c2":2}}');
-- 预期结果：返回合并后的jsonb对象{"d": "test", "a": [1, 2], "g": "test2", "c": {"c1":1, "c2":2}}

