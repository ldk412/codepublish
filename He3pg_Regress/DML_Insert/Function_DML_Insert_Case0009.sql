-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例9：插入大文本数据，验证 TOASTed value，成功
INSERT INTO inserttest VALUES (30, 50, repeat('x', 10000));

