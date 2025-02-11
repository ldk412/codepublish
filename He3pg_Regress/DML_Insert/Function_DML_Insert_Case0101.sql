-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例101：验证插入数据后的结果，成功
SELECT tableoid::regclass, * FROM mlparted ORDER BY a, b, c, d;
-- 预期结果：
--  tableoid   | a | b  | c | d 
---------------+---+----+---+---
-- mlparted11  | 1 |  2 | a | 1
-- mlparted5_a | 1 | 40 | a | 1
-- mlparted5_b | 1 | 45 | b | 1
-- (3 rows)

ALTER TABLE mlparted DROP COLUMN d;
DROP TABLE mlparted5;

