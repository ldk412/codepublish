-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 COPY (SELECT) FROM，失败
-- 预期失败：语法错误
COPY (SELECT * FROM test1) FROM STDIN;
ERROR:  syntax error at or near "from"
LINE 1: COPY (SELECT * FROM test1) FROM STDIN;
                                   ^