-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表



-- 创建PLine表，成功
create table PLine (
                       slotname	char(20),
                       phonenumber	char(20),
                       comment	text,
                       backlink	char(20)
);

-- 为PLine表创建唯一索引，成功
create unique index PLine_name on PLine using btree (slotname bpchar_ops);


    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;