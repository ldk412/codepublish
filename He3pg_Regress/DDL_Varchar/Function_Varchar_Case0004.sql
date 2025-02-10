-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;




-- 插入数字（自动转换为字符串）数据，成功
INSERT INTO VARCHAR_TBL (f1) VALUES (2);