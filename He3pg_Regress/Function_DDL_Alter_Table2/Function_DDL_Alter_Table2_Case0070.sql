-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例70: 测试分区表的ALTER TABLE命令
-- Step1: 创建分区表
CREATE TABLE list_parted2 (
	a int,
	b text
) PARTITION BY LIST (a);
-- 预期结果：成功

-- Step2: 测试仅对父表添加/删除NOT NULL或检查约束成功
ALTER TABLE ONLY list_parted2 ALTER b SET NOT NULL;
ALTER TABLE ONLY list_parted2 ADD CONSTRAINT check_b CHECK (b <> 'zz');
-- 预期结果：成功


-- Step3: 清理测试环境
DROP TABLE list_parted2;
-- 预期结果：成功



