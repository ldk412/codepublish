-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- Infinity 后带非法字符，预期失败
SELECT ' INFINITY    x'::float4;  --fail