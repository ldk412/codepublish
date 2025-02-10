-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 测试浮点数的上溢，失败
SELECT '10e400'::float8;  --fail

-- 测试浮点数的下溢，失败
SELECT '-10e400'::float8;  --fail

-- 测试浮点数的下溢，失败
SELECT '10e-400'::float8;  --fail

-- 测试浮点数的下溢，失败
SELECT '-10e-400'::float8;  --fail