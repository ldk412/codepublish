-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);

-- 测试修改 fullname 表结构，成功
alter table fullname add column suffix text default '';

-- 清理资源
drop table  fullname;


