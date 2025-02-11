-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例121：插入数据到分区表，成功
INSERT INTO donothingbrtrig_test VALUES (1, 'foo'), (2, 'bar');
-- NOTICE:  b: foo
-- NOTICE:  b: bar

SELECT tableoid::regclass, * FROM donothingbrtrig_test;
-- 预期结果：
--  tableoid | a | b 
-- ----------+---+---
-- (0 rows)

