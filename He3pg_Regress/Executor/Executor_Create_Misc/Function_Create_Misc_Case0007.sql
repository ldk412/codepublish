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



-- 插入数据到b_star表，成功
INSERT INTO b_star (class, a, b) VALUES ('b', 3, 'mumble'::text);

-- 插入数据到b_star表，成功
INSERT INTO b_star (class, a) VALUES ('b', 4);

-- 插入数据到b_star表，成功
INSERT INTO b_star (class, b) VALUES ('b', 'bumble'::text);

-- 插入数据到b_star表，成功
INSERT INTO b_star (class) VALUES ('b');




-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


