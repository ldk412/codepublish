-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 测试 CSV 格式和引号，成功
COPY (SELECT t FROM test1 WHERE id = 1) TO STDOUT CSV HEADER FORCE QUOTE t;
-- 输出：
-- t
-- "a"