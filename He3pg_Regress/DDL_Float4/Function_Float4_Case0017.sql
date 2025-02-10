-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 插入带多余空格的负数，预期失败
INSERT INTO FLOAT4_TBL(f1) VALUES ('     - 3.0');  --fail