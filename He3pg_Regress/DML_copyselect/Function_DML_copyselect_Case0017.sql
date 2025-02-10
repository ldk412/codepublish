-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 psql 多命令字符串，成功
COPY (SELECT 1) TO STDOUT\; SELECT 1/0; -- 输出 1，然后报错
1
ERROR:  division by zero

SELECT 1/0\; COPY (SELECT 1) TO STDOUT; -- 只报错
ERROR:  division by zero

COPY (SELECT 1) TO STDOUT\; COPY (SELECT 2) TO STDOUT\; SELECT 0\; SELECT 3; -- 输出 1 2 3
1
2
 ?column? 
----------
        3
(1 row)