-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例16：测试 ORDER BY 选项，成功
CREATE TEMP TABLE foo (f1 int);
INSERT INTO foo VALUES (42), (3), (10), (7), (NULL), (NULL), (1);
SELECT * FROM foo ORDER BY f1;
-- 预期结果：返回按 f1 升序排序的结果

