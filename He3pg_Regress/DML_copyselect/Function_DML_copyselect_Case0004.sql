-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY (SELECT) TO，成功
COPY (SELECT t FROM test1 WHERE id = 1) TO STDOUT;
-- 输出：
-- a