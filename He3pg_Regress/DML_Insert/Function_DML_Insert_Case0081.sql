-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例81：插入数据到 mlparted，失败（违反约束 check_b）
INSERT INTO mlparted VALUES (1, 45, 'a');
-- 预期错误：ERROR:  new row for relation "mlparted5a" violates check constraint "check_b"
-- DETAIL:  Failing row contains (1, 45, a).

