-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例61: 测试分区表的附加和验证（验证扫描）
-- Step1: 创建分区表
CREATE TABLE quuux (a int, b text) PARTITION BY LIST (a);
CREATE TABLE quuux_default PARTITION OF quuux DEFAULT PARTITION BY LIST (b);
CREATE TABLE quuux_default1 PARTITION OF quuux_default (
	CONSTRAINT check_1 CHECK (a IS NOT NULL AND a = 1)
) FOR VALUES IN ('b');
-- 预期结果：成功

-- Step2: 测试附加分区（验证扫描）
CREATE TABLE quuux1 (a int, b text);
ALTER TABLE quuux ATTACH PARTITION quuux1 FOR VALUES IN (1); -- 验证扫描
-- 预期结果：成功

-- Step3: 测试附加分区（跳过验证扫描）
CREATE TABLE quuux2 (a int, b text);
ALTER TABLE quuux ATTACH PARTITION quuux2 FOR VALUES IN (2); -- 跳过验证扫描
-- 预期结果：成功

-- Step4: 清理测试环境
DROP TABLE quuux, quuux1, quuux2;
-- 预期结果：成功



