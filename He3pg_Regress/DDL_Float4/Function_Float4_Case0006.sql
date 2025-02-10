-- @testpoint: Regress, Function, Float4
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 插入正常值，成功
INSERT INTO FLOAT4_TBL(f1) VALUES ('1.2345678901234e-20');