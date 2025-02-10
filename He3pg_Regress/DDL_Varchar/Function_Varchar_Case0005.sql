-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao


-- 设置搜索路径
SET search_path = collate_tests;




-- 插入单个字符的空字符串（零长度字符串），成功
INSERT INTO VARCHAR_TBL (f1) VALUES ('');