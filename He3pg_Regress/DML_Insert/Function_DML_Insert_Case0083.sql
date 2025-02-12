-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例83：插入数据到 mlparted5，失败（违反分区约束）
INSERT INTO mlparted5 (a, b, c) VALUES (1, 40, 'a');
-- 预期错误：ERROR:  new row for relation "mlparted5a" violates partition constraint
-- DETAIL:  Failing row contains (b, 1, 40).

