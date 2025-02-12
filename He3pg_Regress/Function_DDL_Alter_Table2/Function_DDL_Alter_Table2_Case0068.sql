-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例68: 测试分区表的分离操作
-- Step1: 创建分区表
CREATE TABLE range_parted2 (
	a int
) PARTITION BY RANGE(a);
-- 预期结果：成功

-- Step2: 创建分区并分离
CREATE TABLE part_rp PARTITION OF range_parted2 FOR VALUES FROM (0) to (100);
ALTER TABLE range_parted2 DETACH PARTITION part_rp;
-- 预期结果：成功

-- Step3: 测试分离后的分区未被删除
SELECT * from part_rp;
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE range_parted2, part_rp;
-- 预期结果：成功



