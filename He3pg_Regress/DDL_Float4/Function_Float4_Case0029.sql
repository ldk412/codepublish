-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 特殊值的运算，成功
SELECT 'nan'::float4 / 'nan'::float4;