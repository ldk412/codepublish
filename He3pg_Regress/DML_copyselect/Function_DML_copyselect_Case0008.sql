-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY (SELECT) TO（带列名），失败
-- 预期失败：语法错误
COPY (SELECT * FROM test1) (t, id) TO STDOUT;
ERROR:  syntax error at or near "("
LINE 1: COPY (SELECT * FROM test1) (t, id) TO STDOUT;
                                   ^