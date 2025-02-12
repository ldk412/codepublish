-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例65：验证插入数据后的结果，成功
SELECT tableoid::regclass, a FROM list_parted;
-- 预期结果：
--   tableoid   | a  
-- -------------+----
-- part_default |   
-- part_default |  1
-- part_default | -1
-- (3 rows)

