-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表


-- 创建PField表，成功
create table PField (
                        name	text,
                        comment	text
);

-- 为PField表创建唯一索引，成功
create unique index PField_name on PField using btree (name text_ops);


    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;