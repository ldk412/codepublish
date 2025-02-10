-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例33：验证 jsonb_build_object 函数的使用
-- 用例描述：验证 jsonb_build_object 函数是否可以正确构建 JSONB 对象，包括嵌套对象和数组
-- Step1：验证基本使用
SELECT jsonb_build_object('a',1,'b',1.2,'c',true,'d',null,'e',json '{"x": 3, "y": [1,2,3]}');
-- 预期结果：返回一个包含不同类型的值的 JSONB 对象
-- Step2：验证嵌套对象
SELECT jsonb_build_object(
       'a', jsonb_build_object('b',false,'c',99),
       'd', jsonb_build_object('e',array[9,8,7]::int[],
           'f', (select row_to_json(r) from ( select relkind, oid::regclass as name from pg_class where relname = 'pg_class') r)));
-- 预期结果：返回一个包含嵌套对象和数组的 JSONB 对象
-- Step3：验证错误用例 - 键为数组
SELECT jsonb_build_object('{a,b,c}'::text[]); -- error
-- 预期结果：抛出错误，键不能为数组
-- Step4：验证错误用例 - 键为数组
SELECT jsonb_build_object('{a,b,c}'::text[], '{d,e,f}'::text[]); -- error, key cannot be array
-- 预期结果：抛出错误，键不能为数组
-- Step5：验证错误用例 - 参数数量不为偶数
SELECT jsonb_build_object('a', 'b', 'c'); -- error
-- 预期结果：抛出错误，参数数量必须为偶数
-- Step6：验证错误用例 - 键不能为 NULL
SELECT jsonb_build_object(NULL, 'a'); -- error, key cannot be NULL
-- 预期结果：抛出错误，键不能为 NULL
-- Step7：验证值为 NULL
SELECT jsonb_build_object('a', NULL); -- ok
-- 预期结果：返回一个包含键值对的 JSONB 对象，值为 NULL
-- Step8：验证使用 VARIADIC 参数
SELECT jsonb_build_object(VARIADIC NULL::text[]); -- ok
-- 预期结果：返回一个空的 JSONB 对象
-- Step9：验证使用空数组
SELECT jsonb_build_object(VARIADIC '{}'::text[]); -- ok
-- 预期结果：返回一个空的 JSONB 对象
-- Step10：验证错误用例 - VARIADIC 参数为奇数个元素
SELECT jsonb_build_object(VARIADIC '{a,b,c}'::text[]); -- error
-- 预期结果：抛出错误，VARIADIC 参数的元素数量必须为偶数
-- Step11：验证正确用例 - VARIADIC 参数为包含 NULL 值的数组
SELECT jsonb_build_object(VARIADIC ARRAY['a', NULL]::text[]); -- ok
-- 预期结果：返回一个 JSONB 对象，键为 'a'，值为 NULL
-- Step12：验证错误用例 - VARIADIC 参数中键为 NULL
SELECT jsonb_build_object(VARIADIC ARRAY[NULL, 'a']::text[]); -- error, key cannot be NULL
-- 预期结果：抛出错误，键不能为 NULL
-- Step13：验证使用一维数组
SELECT jsonb_build_object(VARIADIC '{1,2,3,4}'::text[]); -- ok
-- 预期结果：返回一个包含键值对的 JSONB 对象
-- Step14：验证使用整数数组
SELECT jsonb_build_object(VARIADIC '{1,2,3,4}'::int[]); -- ok
-- 预期结果：返回一个包含键值对的 JSONB 对象
-- Step15：验证使用二维数组
SELECT jsonb_build_object(VARIADIC '{{1,4},{2,5},{3,6}}'::int[][]); -- ok
-- 预期结果：返回一个包含键值对的 JSONB 对象

