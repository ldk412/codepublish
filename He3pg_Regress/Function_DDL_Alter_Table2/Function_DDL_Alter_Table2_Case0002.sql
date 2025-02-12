-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例2: 测试继承表的列合并错误情况
-- Step1: 创建父表
drop table if exists parent;
create table parent (a float8, b numeric(10,4), c text collate "C");
-- 预期结果：成功

-- Step2: 测试继承表的列合并错误情况
create table child (a float4) inherits (parent); -- 预期结果：失败
create table child (b decimal(10,7)) inherits (parent); -- 预期结果：失败
create table child (c text collate "POSIX") inherits (parent); -- 预期结果：失败
create table child (a double precision, b decimal(10,4)) inherits (parent);-- 预期结果：成功


-- Step3: 清理测试环境
drop table child;
drop table parent;
-- 预期结果：成功



