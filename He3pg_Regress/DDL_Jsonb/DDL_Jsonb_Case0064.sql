-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例64：验证 jsonb_array_elements 和 jsonb_array_elements_text 函数的行为
-- 用例描述：验证 jsonb_array_elements 和 jsonb_array_elements_text 函数是否可以正确提取 JSONB 数组中的元素
-- Step1：验证 jsonb_array_elements 函数
SELECT jsonb_array_elements('[1,true,[1,[2,3]],null,{"f1":1,"f2":[7,8,9]},false]');
-- 预期结果：返回数组中的每个元素
-- Step2：验证 jsonb_array_elements 函数，使用 FROM 子句
SELECT * FROM jsonb_array_elements('[1,true,[1,[2,3]],null,{"f1":1,"f2":[7,8,9]},false]') q;
-- 预期结果：返回数组中的每个元素
-- Step3：验证 jsonb_array_elements_text 函数
SELECT jsonb_array_elements_text('[1,true,[1,[2,3]],null,{"f1":1,"f2":[7,8,9]},false,"stringy"]');
-- 预期结果：返回数组中的每个元素的文本值
-- Step4：验证 jsonb_array_elements_text 函数，使用 FROM 子句
SELECT * FROM jsonb_array_elements_text('[1,true,[1,[2,3]],null,{"f1":1,"f2":[7,8,9]},false,"stringy"]') q;
-- 预期结果：返回数组中的每个元素的文本值

