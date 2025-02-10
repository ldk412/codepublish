-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 查询操作，成功
SELECT '' AS three, f.* FROM FLOAT4_TBL f WHERE  f.f1 < '1004.3';