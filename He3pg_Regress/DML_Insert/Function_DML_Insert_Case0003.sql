-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例3：插入数据时指定部分列，使用 DEFAULT，成功
INSERT INTO inserttest (col2, col3) VALUES (3, DEFAULT);
INSERT INTO inserttest (col1, col2, col3) VALUES (DEFAULT, 5, DEFAULT);
INSERT INTO inserttest VALUES (DEFAULT, 5, 'test');
INSERT INTO inserttest VALUES (DEFAULT, 7);

