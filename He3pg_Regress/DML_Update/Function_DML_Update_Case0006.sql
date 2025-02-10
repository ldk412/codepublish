-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 插入更多测试数据
INSERT INTO update_test SELECT a,b+1,c FROM update_test;

-- 查询插入后的数据
SELECT * FROM update_test;

-- 使用多列更新语法
UPDATE update_test SET (c,b,a) = ('bugle', b+11, DEFAULT) WHERE c = 'foo';

-- 查询更新后的数据
SELECT * FROM update_test;

-- 预期结果：
-- 查询插入后的数据：
--   a  | b  |  c  
-- -----+----+-----
--  100 | 20 | foo
--  100 | 20 | 
--  100 | 21 | foo
--  100 | 21 | 
-- (4 rows)
-- 查询更新后的数据：
--   a  | b  |   c   
-- -----+----+-------
--  100 | 20 | 
--  100 | 21 | 
--   10 | 31 | bugle
--   10 | 32 | bugle
-- (4 rows)