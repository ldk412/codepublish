-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例55: 测试默认分区的创建和附加
-- Step1: 创建默认分区
CREATE TABLE range_parted (
                              a int,
                              b int
) PARTITION BY RANGE (a, b);
CREATE TABLE partr_def1 PARTITION OF range_parted DEFAULT;
-- 预期结果：成功

-- Step2: 测试创建第二个默认分区失败
CREATE TABLE part1 (
                       a int NOT NULL CHECK (a = 1),
                       b int NOT NULL CHECK (b >= 1 AND b <= 10)
);
CREATE TABLE partr_def2 (LIKE part1 INCLUDING CONSTRAINTS);
ALTER TABLE range_parted ATTACH PARTITION partr_def2 DEFAULT;
-- 预期结果：失败

-- Step3: 测试附加重叠分区失败
INSERT INTO partr_def1 VALUES (2, 10);
CREATE TABLE part3 (LIKE range_parted);
ALTER TABLE range_parted ATTACH PARTITION part3 FOR VALUES FROM (2, 10) TO (2, 20);
-- 预期结果：失败

-- Step4: 测试附加非重叠分区成功
ALTER TABLE range_parted ATTACH PARTITION part3 FOR VALUES FROM (3, 10) TO (3, 20);
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE range_parted, partr_def1, part3;
-- 预期结果：成功



