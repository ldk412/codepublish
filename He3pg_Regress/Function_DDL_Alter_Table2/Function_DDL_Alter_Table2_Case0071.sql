-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例71: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE parted_no_parts (a int) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试对无分区的分区表添加/删除列成功
ALTER TABLE ONLY parted_no_parts ALTER a SET NOT NULL;
ALTER TABLE ONLY parted_no_parts ADD CONSTRAINT check_a CHECK (a > 0);
ALTER TABLE ONLY parted_no_parts ALTER a DROP NOT NULL;
ALTER TABLE ONLY parted_no_parts DROP CONSTRAINT check_a;
-- 预期结果：成功

-- Step3: 清理测试环境
DROP TABLE parted_no_parts;
-- 预期结果：成功



