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
CREATE TABLE b_star (
                        b 			text
) INHERITS (a_star);
CREATE TABLE c_star (
                        c 			name
) INHERITS (a_star);




    -- 插入数据到c_star表，成功
INSERT INTO c_star (class, a, c) VALUES ('c', 5, 'hi mom'::name);

-- 插入数据到c_star表，成功
INSERT INTO c_star (class, a) VALUES ('c', 6);

-- 插入数据到c_star表，成功
INSERT INTO c_star (class, c) VALUES ('c', 'hi paul'::name);

-- 插入数据到c_star表，成功
INSERT INTO c_star (class) VALUES ('c');




-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


