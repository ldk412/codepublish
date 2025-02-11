-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例80：向 mlparted 添加约束 check_b，成功
ALTER TABLE mlparted ADD CONSTRAINT check_b CHECK (a = 1 AND b < 45);

