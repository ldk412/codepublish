-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;


-- 非法 NaN 格式，预期失败
SELECT 'N A N'::float4; --fail