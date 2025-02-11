-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例2：插入数据时使用 DEFAULT，失败（col2 为 NOT NULL，不能使用 DEFAULT）
INSERT INTO inserttest (col1, col2, col3) VALUES (DEFAULT, DEFAULT, DEFAULT);
-- 预期错误：ERROR:  null value in column "col2" violates not-null constraint

