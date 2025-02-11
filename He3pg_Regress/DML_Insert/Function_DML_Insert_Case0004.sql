-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例4：验证插入数据后的结果，成功
SELECT * FROM inserttest;
-- 预期结果：
--  col1 | col2 |  col3   
-- ------+------+---------
--       |    3 | testing
--       |    5 | testing
--       |    5 | test
--       |    7 | testing

