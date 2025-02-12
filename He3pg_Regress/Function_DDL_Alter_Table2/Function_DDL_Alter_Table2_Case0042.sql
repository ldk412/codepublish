-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例42: 测试IF EXISTS选项
-- Step1: 创建表和schema
CREATE TABLE tt8(a int);
CREATE SCHEMA alter2;
-- 预期结果：成功

-- Step2: 测试不存在的表的ALTER操作
ALTER TABLE IF EXISTS tt9 ADD COLUMN f int;
-- 预期结果：成功（无操作）

-- Step3: 测试存在的表的ALTER操作
ALTER TABLE IF EXISTS tt8 ADD COLUMN f int;
ALTER TABLE IF EXISTS tt8 ADD CONSTRAINT xxx PRIMARY KEY(f);
-- 预期结果：成功

-- Step4: 更改表的schema
ALTER TABLE IF EXISTS tt8 SET SCHEMA alter2;
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE alter2.tt8;
DROP SCHEMA alter2;
-- 预期结果：成功



