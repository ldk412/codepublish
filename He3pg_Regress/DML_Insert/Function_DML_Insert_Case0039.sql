-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例39：验证插入数据后的结果，成功
SELECT tableoid::regclass, * FROM list_parted;
-- 预期结果：
--      tableoid      | a  | b  
--------------------+----+----
-- part_cc_dd         | cC |  1
-- part_ee_ff1        | ff |  1
-- part_ee_ff2        | ff | 11
-- part_xx_yy_p1      | xx |  1
-- part_xx_yy_defpart | yy |  2
-- part_null          |    |  0
-- part_default_p1    | cd | 25
-- part_default_p1    | ab | 21
-- part_default_p2    | de | 35
-- (9 rows)

