-- @testpoint: Regress, Function, Name
-- @owner: chenxumei

-- 测试用例1：验证`name`类型字符串比较
-- 用例描述：验证`name`类型字符串在比较时是否按照预期进行相等性比较，测试两个`name`类型字符串是否在长度和内容上严格匹配。
-- Step1：验证相同字符串的比较结果
SELECT name 'name string' = name 'name string' AS "True";
-- Step2：验证不同字符串的比较结果
SELECT name 'name string' = name 'name string ' AS "False";
-- 预期结果：第一步返回`True`，表示两个完全相同的字符串比较结果为相等；第二步返回`False`，表示两个字符串（即使仅有一个空格差异）比较结果为不相等。

