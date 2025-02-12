-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例77: 测试多级分区场景
-- Step1: 创建多级分区表
CREATE TABLE p (a int, b int) PARTITION BY RANGE (a, b);
CREATE TABLE p1 (b int, a int NOT NULL) PARTITION BY RANGE (b);
CREATE TABLE p11 (LIKE p1);
-- 预期结果：成功

-- Step2: 测试附加分区
ALTER TABLE p1 ATTACH PARTITION p11 FOR VALUES FROM (2) TO (5);
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE p, p1, p11;
-- 预期结果：成功



