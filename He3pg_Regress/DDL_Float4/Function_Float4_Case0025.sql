-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- NaN 后带非法字符，预期失败
SELECT 'NaN x'::float4;  --fail