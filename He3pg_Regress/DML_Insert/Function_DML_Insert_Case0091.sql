-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例91：验证插入数据后的结果，成功
SELECT tableoid::regclass, * FROM mlparted_def;
-- 预期结果：
--   tableoid    | a  |  b  | c 
-----------------+----+-----+---
-- mlparted_def1 | 40 | 100 | 
-- mlparted_def1 | 42 | 100 | 
-- mlparted_def2 | 54 |  50 | 
-- mlparted_defd | 70 | 100 | 
-- (4 rows)

