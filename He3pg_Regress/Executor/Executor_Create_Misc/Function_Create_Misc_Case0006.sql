-- @testpoint: Regress, Function, Create_Misc
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE a_star (
                        class		char,
                        a 			int4
);




-- 插入数据到a_star表，成功
INSERT INTO a_star (class, a) VALUES ('a', 1);

-- 插入数据到a_star表，成功
INSERT INTO a_star (class, a) VALUES ('a', 2);

-- 插入数据到a_star表，成功
INSERT INTO a_star (class) VALUES ('a');



-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


