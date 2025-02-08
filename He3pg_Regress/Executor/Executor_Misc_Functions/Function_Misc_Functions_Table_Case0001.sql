-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3
-- 测试 num_nonnulls() 函数
-- 测试单个参数为 NULL
SELECT num_nonnulls(NULL); -- 预期结果：0

-- 测试单个非 NULL 参数
SELECT num_nonnulls('1'); -- 预期结果：1

-- 测试显式类型转换的 NULL 参数
SELECT num_nonnulls(NULL::text); -- 预期结果：0

-- 测试多个参数，部分为 NULL
SELECT num_nonnulls(NULL::text, NULL::int); -- 预期结果：0

-- 测试多个参数，部分为 NULL 和非 NULL
SELECT num_nonnulls(1, 2, NULL::text, NULL::point, '', int8 '9', 1.0 / NULL); -- 预期结果：5

-- 测试变长参数数组
SELECT num_nonnulls(VARIADIC '{1,2,NULL,3}'::int[]); -- 预期结果：3

-- 测试变长参数文本数组
SELECT num_nonnulls(VARIADIC '{"1","2","3","4"}'::text[]); -- 预期结果：4

-- 测试变长参数，生成的数组
SELECT num_nonnulls(VARIADIC ARRAY(SELECT CASE WHEN i <> 40 THEN i END FROM generate_series(1, 100) i)); -- 预期结果：99

-- 特殊情况：空数组
SELECT num_nonnulls(VARIADIC NULL::text[]); -- 预期结果：0
SELECT num_nonnulls(VARIADIC '{}'::int[]); -- 预期结果：0