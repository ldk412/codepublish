-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 \copy 视图 v_test1 TO，失败
-- 预期失败：无法从视图 "v_test1" 中复制
\copy v_test1 TO STDOUT;
ERROR:  cannot copy from view "v_test1"
HINT:  Try the COPY (SELECT ...) TO variant.