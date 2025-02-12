-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例51: 测试分区表的约束和索引
-- Step1: 创建分区表
DROP TABLE IF EXISTS partitioned, nonpartitioned;
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE (a, (a+b+1));
-- 预期结果：成功

-- Step2: 测试不支持的约束类型
ALTER TABLE partitioned ADD EXCLUDE USING gist (a WITH &&); -- 不支持，应失败
-- 预期结果：失败

-- Step3: 测试删除分区键列
ALTER TABLE partitioned DROP COLUMN a; -- 不允许，应失败
ALTER TABLE partitioned ALTER COLUMN a TYPE char(5); -- 不允许，应失败
-- 预期结果：失败

-- Step4: 测试分区表的继承
CREATE TABLE nonpartitioned (
	a int,
	b int
);
ALTER TABLE partitioned INHERIT nonpartitioned; -- 不允许，应失败
ALTER TABLE nonpartitioned INHERIT partitioned; -- 不允许，应失败
-- 预期结果：失败

-- Step5: 清理测试环境
DROP TABLE partitioned, nonpartitioned;
-- 预期结果：成功



