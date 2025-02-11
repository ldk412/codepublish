-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例114：检查插入数据后的结果，成功
SELECT tableoid::regclass::text, * FROM mcrparted ORDER BY 1;
-- 预期结果：
--  tableoid  | a  |  b   |  c   
-- -----------+----+------+------
-- mcrparted0 |  0 |    1 |    1
-- mcrparted0 |  0 |    1 |    1
-- mcrparted1 |  9 | 1000 |    1
-- mcrparted1 |  9 | 1000 |    1
-- mcrparted1 | 10 |    5 |   -1
-- mcrparted1 | 10 |    5 |   -1
-- mcrparted2 | 10 |    6 | 1000
-- mcrparted2 | 10 |    6 | 1000
-- mcrparted2 | 10 | 1000 | 1000
-- mcrparted2 | 10 | 1000 | 1000
-- mcrparted5 | 30 |   21 |   20
-- mcrparted5 | 30 |   21 |   20
-- (14 rows)

DROP TABLE mcrparted;


