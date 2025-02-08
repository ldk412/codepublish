Function_Hs_primary_setup_Case0001.sql-- @testpoint: Regress, Function, Hs_primary_setup
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表


-- 创建表hs2，成功
drop table if exists hs2;
create table hs2 (col1 integer primary key);
insert into hs2 values (12);
insert into hs2 values (13);

-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;