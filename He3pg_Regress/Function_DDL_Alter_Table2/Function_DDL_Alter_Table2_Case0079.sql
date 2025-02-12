-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例79: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE attmp (i integer);
-- 预期结果：成功

-- Step2: 测试ALTER COLUMN选项
INSERT INTO attmp VALUES (1);
ALTER TABLE attmp ALTER COLUMN i SET (n_distinct = 1, n_distinct_inherited = 2);
ALTER TABLE attmp ALTER COLUMN i RESET (n_distinct_inherited);
ANALYZE attmp;
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE attmp;
-- 预期结果：成功



