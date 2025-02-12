-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例12: 测试多级继承表的列删除和查询（复杂情况）
-- Step1: 创建表并测试列删除
create table p1 (f1 int, f2 int);
create table p2 (id2 int, name text, height int);
create table c1 (age int) inherits (p1, p2);
create table gc1 () inherits (c1);
-- 预期结果：成功

-- Step2: 查询表结构
select relname, attname, attinhcount, attislocal
from pg_class join pg_attribute on (pg_class.oid = pg_attribute.attrelid)
where relname in ('p1', 'p2', 'c1', 'gc1') and attnum > 0 and not attisdropped
order by relname, attnum;
-- 预期结果：成功

-- Step3: 测试删除父表列成功情况
alter table only p1 drop column f2; -- 预期结果：成功
alter table p2 drop column name; -- 预期结果：成功
-- 预期结果：成功

-- Step4: 测试删除子表列失败情况
alter table gc1 drop column name; -- 预期结果：失败
-- 预期结果：失败

-- Step5: 测试删除子表列成功情况
alter table c1 drop column name; -- 预期结果：name不存在
-- 预期结果：成功

-- Step6: 测试删除父表列成功情况
alter table p2 drop column height; -- 预期结果：name不存在
-- 预期结果：成功

-- Step7: 清理测试环境
drop table p1, p2 cascade;
-- 预期结果：成功



