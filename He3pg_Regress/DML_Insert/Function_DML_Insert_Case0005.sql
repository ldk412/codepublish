-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例5：插入数据时列数不匹配，失败
INSERT INTO inserttest (col1, col2, col3) VALUES (DEFAULT, DEFAULT);
-- 预期错误：ERROR:  INSERT has more target columns than expressions

INSERT INTO inserttest (col1, col2, col3) VALUES (1, 2);
-- 预期错误：ERROR:  INSERT has more target columns than expressions

INSERT INTO inserttest (col1) VALUES (1, 2);
-- 预期错误：ERROR:  INSERT has more expressions than target columns

INSERT INTO inserttest (col1) VALUES (DEFAULT, DEFAULT);
-- 预期错误：ERROR:  INSERT has more expressions than target columns

