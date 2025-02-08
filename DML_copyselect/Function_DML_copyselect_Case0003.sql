-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY 视图 v_test1 TO，失败
-- 预期失败：无法从视图 "v_test1" 中复制
COPY v_test1 TO STDOUT;
ERROR:  cannot copy from view "v_test1"
HINT:  Try the COPY (SELECT ...) TO variant.