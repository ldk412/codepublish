-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例15：插入数据到复合类型字段时使用 DEFAULT，失败
INSERT INTO inserttest (f3.if1, f3.if2) VALUES (1, DEFAULT);
-- 预期错误：ERROR:  cannot set a subfield to DEFAULT

