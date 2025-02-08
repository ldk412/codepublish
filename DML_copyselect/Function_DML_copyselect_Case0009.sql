-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 JOIN，成功
COPY (SELECT * FROM test1 JOIN test2 USING (id)) TO STDOUT;
-- 输出：
-- 1	a	A
-- 2	b	B
-- 3	c	C
-- 4	d	D
-- 5	e	E