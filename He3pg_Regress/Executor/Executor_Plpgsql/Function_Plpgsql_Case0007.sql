-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表



-- 创建HSlot表，成功
create table HSlot (
                       slotname	char(20),
                       hubname	char(14),
                       slotno	integer,
                       slotlink	char(20)
);

-- 为HSlot表创建唯一索引，成功
create unique index HSlot_name on HSlot using btree (slotname bpchar_ops);

-- 为HSlot表创建辅助索引，成功
create index HSlot_hubname on HSlot using btree (hubname bpchar_ops);

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;