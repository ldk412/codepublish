-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例41: 测试表的类型更改
-- Step1: 创建类型和表
CREATE TYPE tt_t0 AS (z inet, x int, y numeric(8,2));
CREATE TABLE tt0 (x int NOT NULL, y numeric(8,2));
-- 预期结果：成功

-- Step2: 更改表的类型
ALTER TABLE tt0 OF tt_t0;
-- 预期结果：失败，table has column "x" where type requires "z"

-- Step4: 清理测试环境
DROP TABLE tt0;
DROP TYPE tt_t0;
-- 预期结果：成功



