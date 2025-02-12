-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例73: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试添加NO INHERIT约束失败
ALTER TABLE list_parted2 ADD CONSTRAINT check_b2 CHECK (b <> 'zz') NO INHERIT;
-- 预期结果：失败

-- Step3: 清理测试环境
DROP TABLE list_parted2;
-- 预期结果：成功



