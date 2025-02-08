-- @testpoint: Regress, Function, Create_Misc
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE equipment_r (
                             name 		text,
                             hobby		text
);




INSERT INTO equipment_r (name, hobby) VALUES ('advil', 'posthacking');

-- 插入数据到equipment_r表，成功
INSERT INTO equipment_r (name, hobby) VALUES ('peet''s coffee', 'posthacking');

-- 插入数据到equipment_r表，成功
INSERT INTO equipment_r (name, hobby) VALUES ('hightops', 'basketball');

-- 插入数据到equipment_r表，成功
INSERT INTO equipment_r (name, hobby) VALUES ('guts', 'skywalking');


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;
