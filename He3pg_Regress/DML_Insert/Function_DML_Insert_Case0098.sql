-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例98：测试多级元组，成功
ALTER TABLE mlparted ADD COLUMN e int, ADD COLUMN d int;
ALTER TABLE mlparted DROP COLUMN e;
INSERT INTO mlparted VALUES (1, 2, 'a', 1);
INSERT INTO mlparted VALUES (1, 40, 'a', 1);  -- goes to mlparted5_a
INSERT INTO mlparted VALUES (1, 45, 'b', 1);  -- goes to mlparted5_b

