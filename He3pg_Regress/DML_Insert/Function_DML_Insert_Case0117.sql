-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例117：直接插入数据到分区表，失败（违反分区约束）
INSERT INTO brtrigpartcon1 VALUES (1, 'hi there');
-- 预期错误：ERROR:  new row for relation "brtrigpartcon1" violates partition constraint
-- DETAIL:  Failing row contains (2, hi there).

