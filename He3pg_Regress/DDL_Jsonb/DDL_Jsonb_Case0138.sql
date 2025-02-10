-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例138：验证ts_headline函数对jsonb类型的特殊值的处理
-- 用例描述：验证ts_headline函数对jsonb类型的null、空对象和空数组的处理是否正确
-- Step1：验证null值
SELECT ts_headline('null'::jsonb, tsquery('aaa & bbb'));
-- 预期结果：返回空字符串
-- Step2：验证空对象
SELECT ts_headline('{}'::jsonb, tsquery('aaa & bbb'));
-- 预期结果：返回空字符串
-- Step3：验证空数组
SELECT ts_headline('[]'::jsonb, tsquery('aaa & bbb'));
-- 预期结果：返回空字符串

