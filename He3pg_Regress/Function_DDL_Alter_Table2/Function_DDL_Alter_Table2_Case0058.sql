-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例58: 测试分区表的附加和验证
-- Step1: 创建分区表
CREATE TABLE part_5 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 创建默认分区
CREATE TABLE part5_def PARTITION OF part_5 DEFAULT PARTITION BY LIST(a);
CREATE TABLE part5_def_p1 PARTITION OF part5_def FOR VALUES IN (5);
-- 预期结果：成功

-- Step3: 插入数据并测试附加分区失败
INSERT INTO part5_def_p1 VALUES (5, 'y');
CREATE TABLE part5_p1 (LIKE part_5);
ALTER TABLE part_5 ATTACH PARTITION part5_p1 FOR VALUES IN ('y');
-- 预期结果：失败

-- Step4: 清理测试环境
DROP TABLE part_5, part5_def, part5_def_p1, part5_p1;
-- 预期结果：成功



