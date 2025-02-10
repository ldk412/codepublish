-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 插入单个字符数据，成功
INSERT INTO VARCHAR_TBL (f1) VALUES ('a');
INSERT INTO VARCHAR_TBL (f1) VALUES ('A');