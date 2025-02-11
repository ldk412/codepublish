-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例55：验证插入数据后的结果，成功
SELECT tableoid::regclass::text, a, min(b) AS min_b, max(b) AS max_b FROM list_parted GROUP BY 1, 2 ORDER BY 1;
-- 预期结果：
--   tableoid    | a  | min_b | max_b 
---------------+----+-------+-------
-- part_aa_bb    | aa |       |      
-- part_cc_dd    | cc |       |      
-- part_ee_ff1   | Ff |     1 |     9
-- part_ee_ff2   | Ff |    10 |    19
-- part_ee_ff3_1 | Ff |    20 |    24
-- part_ee_ff3_2 | Ff |    25 |    29
-- part_gg2_1    | gg |     1 |     4
-- part_gg2_2    | gg |     5 |     9
-- part_null     |    |     1 |     1
-- (9 rows)

