-- @testpoint: Regress, Function, Varchar
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;

-- 插入超过字段长度限制的字符串，失败
-- 预期失败：字段长度限制为4，插入长度为5的字符串应失败
INSERT INTO VARCHAR_TBL (f1) VALUES ('abcde');  --fail