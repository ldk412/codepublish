-- @testpoint: Regress, Function, Hs_primary_setup
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表


-- 创建表hs1，成功
drop table if exists hs1;
create table hs1 (col1 integer primary key);
insert into hs1 values (1);

-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;