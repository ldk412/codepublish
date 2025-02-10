-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表



-- 创建PHone表，成功
create table PHone (
                       slotname	char(20),
                       comment	text,
                       slotlink	char(20)
);

-- 为PHone表创建唯一索引，成功
create unique index PHone_name on PHone using btree (slotname bpchar_ops);

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;