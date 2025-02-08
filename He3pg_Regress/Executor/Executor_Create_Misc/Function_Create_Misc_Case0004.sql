-- @testpoint: Regress, Function, Create_Misc
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE road (
                      name		text,
                      thepath 	path
);




SELECT * INTO TABLE ramp FROM road WHERE name ~ '.*Ramp';

-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


