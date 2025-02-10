-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例137：验证ts_headline函数对jsonb类型的处理
-- 用例描述：验证ts_headline函数对jsonb类型的处理是否正确，包括默认语言和指定语言
-- Step1：验证默认语言
SELECT ts_headline('{"a": "aaa bbb", "b": {"c": "ccc ddd fff", "c1": "ccc1 ddd1"}, "d": ["ggg hhh", "iii jjj"]}'::jsonb, tsquery('bbb & ddd & hhh'));
-- 预期结果：返回高亮的结果
-- Step2：验证指定语言
SELECT ts_headline('english', '{"a": "aaa bbb", "b": {"c": "ccc ddd fff"}, "d": ["ggg hhh", "iii jjj"]}'::jsonb, tsquery('bbb & ddd & hhh'));
-- 预期结果：返回高亮的结果
-- Step3：验证自定义高亮样式
SELECT ts_headline('{"a": "aaa bbb", "b": {"c": "ccc ddd fff", "c1": "ccc1 ddd1"}, "d": ["ggg hhh", "iii jjj"]}'::jsonb, tsquery('bbb & ddd & hhh'), 'StartSel = <, StopSel = >');
-- 预期结果：返回高亮的结果，使用自定义的开始和结束标记
-- Step4：验证指定语言和自定义高亮样式
SELECT ts_headline('english', '{"a": "aaa bbb", "b": {"c": "ccc ddd fff", "c1": "ccc1 ddd1"}, "d": ["ggg hhh", "iii jjj"]}'::jsonb, tsquery('bbb & ddd & hhh'), 'StartSel = <, StopSel = >');
-- 预期结果：返回高亮的结果，使用自定义的开始和结束标记

