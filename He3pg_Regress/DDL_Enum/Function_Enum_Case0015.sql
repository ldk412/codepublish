-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 创建表，成功
CREATE TABLE enumtest (col rainbow);

-- 插入数据到表，成功
INSERT INTO enumtest VALUES ('red'), ('orange'), ('yellow'), ('green');



-- 查询表中的所有数据，成功
SELECT * FROM enumtest;


