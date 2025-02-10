-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY (SELECT INTO) TO，失败
-- 预期失败：COPY (SELECT INTO) 不被支持
COPY (SELECT t INTO TEMP test3 FROM test1 WHERE id = 3) TO STDOUT;
ERROR:  COPY (SELECT INTO) is not supported