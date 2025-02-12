-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例7：使用 VALUES 插入多行数据，成功
INSERT INTO inserttest VALUES (10, 20, '40'), (-1, 2, DEFAULT),
    ((SELECT 2), (SELECT i FROM (VALUES(3)) AS foo (i)), 'values are fun!');

