-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例93：插入数据到多级分区表，成功
INSERT INTO mlparted VALUES (1, 2, 'a', 1);
INSERT INTO mlparted VALUES (1, 40, 'a', 1);  -- goes to mlparted5_a
INSERT INTO mlparted VALUES (1, 45, 'b', 1);  -- goes to mlparted5_b

