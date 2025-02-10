-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 测试 COPY (INSERT) TO，成功
COPY (INSERT INTO copydml_test (t) VALUES ('f') RETURNING id) TO STDOUT;
-- 输出：6

-- 测试 COPY (UPDATE) TO，成功
COPY (UPDATE copydml_test SET t = 'g' WHERE t = 'f' RETURNING id) TO STDOUT;
-- 输出：6

-- 测试 COPY (DELETE) TO，成功
COPY (DELETE FROM copydml_test WHERE t = 'g' RETURNING id) TO STDOUT;
-- 输出：6