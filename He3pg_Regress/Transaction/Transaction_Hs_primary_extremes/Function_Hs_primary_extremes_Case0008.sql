-- @testpoint: Regress, Function, Portals
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表





-- 创建表hs_extreme，成功
drop table if exists hs_extreme;
create table hs_extreme (col1 integer);


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;
