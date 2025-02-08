-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY (SELECT FOR UPDATE) TO，成功
COPY (SELECT t FROM test1 WHERE id = 3 FOR UPDATE) TO STDOUT;
-- 输出：
-- c