-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例54: 测试分区表的附加和验证
-- Step1: 创建分区表
CREATE TABLE range_parted (
	a int,
	b int
) PARTITION BY RANGE (a, b);
-- 预期结果：成功

-- Step2: 测试验证扫描失败
CREATE TABLE part1 (
	a int NOT NULL CHECK (a = 1),
	b int NOT NULL CHECK (b >= 1 AND b <= 10)
);
INSERT INTO part1 VALUES (1, 10);
ALTER TABLE range_parted ATTACH PARTITION part1 FOR VALUES FROM (1, 1) TO (1, 10); -- 验证失败，应报错
-- 预期结果：失败

-- Step3: 清理数据并重新附加
DELETE FROM part1 WHERE a=1;
ALTER TABLE range_parted ATTACH PARTITION part1 FOR VALUES FROM (1, 1) TO (1, 10);
-- 预期结果：成功

-- Step4: 测试附加分区（带约束）
CREATE TABLE part2 (
	a int NOT NULL CHECK (a = 1),
	b int NOT NULL CHECK (b >= 10 AND b < 18)
);
ALTER TABLE range_parted ATTACH PARTITION part2 FOR VALUES FROM (1, 10) TO (1, 20);
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE range_parted, part1, part2;
-- 预期结果：成功





