-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表



create table IFace (
                       slotname	char(20),
                       sysname	text,
                       ifname	text,
                       slotlink	char(20)
);

-- 为IFace表创建唯一索引，成功
create unique index IFace_name on IFace using btree (slotname bpchar_ops);

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;