-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 \copy (SELECT ...)，成功
\copy (SELECT "id", 'id', 'id""' || t, (id + 1) * id, t, "test1"."t" FROM test1 WHERE id = 3) TO STDOUT;
-- 输出：
-- 3	id	id""c	12	c	c