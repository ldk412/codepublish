-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例125：验证插入数据后的结果，成功
SELECT tableoid::regclass, * FROM mcrparted ORDER BY a, b;
-- 预期结果：
--         tableoid          |    a    |  b  
-- ---------------------------+---------+-----
--  mcrparted1_lt_b           | aaa     |   0
--  mcrparted2_b              | b       |   0
--  mcrparted2_b              | bz      |  10
--  mcrparted3_c_to_common    | c       | -10
--  mcrparted3_c_to_common    | comm    | -10
--  mcrparted4_common_lt_0    | common  | -10
--  mcrparted5_common_0_to_10 | common  |   0
--  mcrparted6_common_ge_10   | common  |  10
--  mcrparted7_gt_common_lt_d | commons |   0
--  mcrparted8_ge_d           | d       | -10
--  mcrparted8_ge_d           | e       |   0
-- (11 rows)

DROP TABLE mcrparted;

