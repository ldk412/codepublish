-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;

-- 插入空格，预期失败
INSERT INTO FLOAT4_TBL(f1) VALUES ('       ');  --fail