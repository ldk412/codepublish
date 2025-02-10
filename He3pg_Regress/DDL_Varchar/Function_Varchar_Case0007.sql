-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;





-- 插入带有尾部空格的字符串，成功
INSERT INTO VARCHAR_TBL (f1) VALUES ('c     ');