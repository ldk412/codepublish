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
CREATE TABLE ihighway () INHERITS (road);
CREATE TABLE shighway (
                          surface		text
) INHERITS (road);




    -- 插入数据到ihighway表，成功
INSERT INTO ihighway SELECT * FROM road WHERE name ~ 'I- .*';

-- 插入数据到shighway表，成功
INSERT INTO shighway SELECT * FROM road WHERE name ~ 'State Hwy.*';

-- 更新shighway表，成功
UPDATE shighway SET surface = 'asphalt';




-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;


