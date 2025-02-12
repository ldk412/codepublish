-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例82: 测试分区表的附加和验证（临时表和永久表）
-- Step1: 创建分区表
CREATE TABLE perm_part_parent (a int) PARTITION BY LIST (a);
CREATE TEMP TABLE temp_part_parent (a int) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试附加分区失败（临时表和永久表）
CREATE TABLE perm_part_child (a int);
CREATE TEMP TABLE temp_part_child (a int);
ALTER TABLE temp_part_parent ATTACH PARTITION perm_part_child DEFAULT; -- 错误
ALTER TABLE perm_part_parent ATTACH PARTITION temp_part_child DEFAULT; -- 错误
-- 预期结果：失败

-- Step3: 测试附加分区成功（临时表和临时表）
ALTER TABLE temp_part_parent ATTACH PARTITION temp_part_child DEFAULT; -- 成功
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE perm_part_parent CASCADE;
DROP TABLE temp_part_parent CASCADE;
-- 预期结果：成功


