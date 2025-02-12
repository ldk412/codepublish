-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例43: 测试约束和索引名称冲突
-- Step1: 创建表并添加约束
CREATE TABLE tt9(c integer);
ALTER TABLE tt9 ADD CHECK(c > 1);
ALTER TABLE tt9 ADD CHECK(c > 2);  -- 检查自动选择非冲突名称
ALTER TABLE tt9 ADD CONSTRAINT foo CHECK(c > 3);
-- 预期结果：成功

-- Step2: 测试重复约束名称失败
ALTER TABLE tt9 ADD CONSTRAINT foo CHECK(c > 4);  -- 重复名称，应失败
-- 预期结果：失败

-- Step3: 添加唯一约束
ALTER TABLE tt9 ADD UNIQUE(c);
ALTER TABLE tt9 ADD UNIQUE(c);  -- 检查自动选择非冲突名称
ALTER TABLE tt9 ADD CONSTRAINT tt9_c_key UNIQUE(c);  -- 重复名称，应失败
-- 预期结果：失败

-- Step4: 测试重复唯一约束名称失败
ALTER TABLE tt9 ADD CONSTRAINT foo UNIQUE(c);  -- 重复名称，应失败
ALTER TABLE tt9 ADD CONSTRAINT tt9_c_key CHECK(c > 5);  -- 重复名称，应失败
-- 预期结果：失败

-- Step5: 清理测试环境
DROP TABLE tt9;
-- 预期结果：成功



