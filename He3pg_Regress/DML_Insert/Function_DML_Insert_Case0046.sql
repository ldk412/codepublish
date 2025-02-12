-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例46：验证插入数据后的结果，成功
SELECT tableoid::regclass, * FROM range_parted;
-- 预期结果：
--  tableoid  | a | b  
-- ----------+---+----
-- part1     | a |  1
-- part1     | a |  1
-- part2     | a | 10
-- part3     | b |  1
-- part4     | b | 10
-- part4     | b | 10
-- part_def  | c | 10
-- part_def  |   |   
-- part_def  | a |   
-- part_def  |   | 19
-- part_def  | b | 20
-- (11 rows)

