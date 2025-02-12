-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例22: 测试继承表的列删除和查询（多级继承）
-- Step1: 创建表并测试列删除
create table depth0 ();
create table depth1 (c text) inherits (depth0);
create table depth2 () inherits (depth1);
alter table depth0 add c text;
-- 预期结果：成功

-- Step2: 查询表结构
select attrelid::regclass, attname, attinhcount, attislocal
from pg_attribute
where attnum > 0 and attrelid::regclass in ('depth0', 'depth1', 'depth2')
order by attrelid::regclass::text, attnum;
-- 预期结果：成功

-- Step3: 清理测试环境
drop table depth0, depth1, depth2 cascade;
-- 预期结果：成功



