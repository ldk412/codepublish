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
CREATE TABLE d_star (
                        d 			float8
) INHERITS (b_star, c_star);
NOTICE:  merging multiple inherited definitions of column "class"
NOTICE:  merging multiple inherited definitions of column "a"




-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, b, c, d)
VALUES ('d', 7, 'grumble'::text, 'hi sunita'::name, '0.0'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, b, c)
VALUES ('d', 8, 'stumble'::text, 'hi koko'::name);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, b, d)
VALUES ('d', 9, 'rumble'::text, '1.1'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, c, d)
VALUES ('d', 10, 'hi kristin'::name, '10.01'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, b, c, d)
VALUES ('d', 'crumble'::text, 'hi boris'::name, '100.001'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, b)
VALUES ('d', 11, 'fumble'::text);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, c)
VALUES ('d', 12, 'hi avi'::name);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a, d)
VALUES ('d', 13, '1000.0001'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, b, c)
VALUES ('d', 'tumble'::text, 'hi andrew'::name);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, b, d)
VALUES ('d', 'humble'::text, '10000.00001'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, c, d)
VALUES ('d', 'hi ginger'::name, '100000.000001'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, a) VALUES ('d', 14);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, b) VALUES ('d', 'jumble'::text);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, c) VALUES ('d', 'hi jolly'::name);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class, d) VALUES ('d', '1000000.0000001'::float8);

-- 插入数据到d_star表，成功
INSERT INTO d_star (class) VALUES ('d');






-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


