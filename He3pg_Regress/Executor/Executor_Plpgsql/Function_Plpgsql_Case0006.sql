-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表



-- 创建Hub表，成功
create table Hub (
                     name	char(14),
                     comment	text,
                     nslots	integer
);

-- 为Hub表创建唯一索引，成功
create unique index Hub_name on Hub using btree (name bpchar_ops);

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;