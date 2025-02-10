-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY 表 test1 TO，成功
COPY test1 TO STDOUT;
-- 输出：
-- 1	a
-- 2	b
-- 3	c
-- 4	d
-- 5	e