-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 插入不同长度的字符串数据，成功
INSERT INTO VARCHAR_TBL (f1) VALUES ('a');
INSERT INTO VARCHAR_TBL (f1) VALUES ('ab');
INSERT INTO VARCHAR_TBL (f1) VALUES ('abcd');