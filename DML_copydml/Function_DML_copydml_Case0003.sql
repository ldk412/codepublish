-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 测试 \copy (INSERT) TO，成功
\copy (INSERT INTO copydml_test (t) VALUES ('f') RETURNING id) TO STDOUT;
-- 输出：7

-- 测试 \copy (UPDATE) TO，成功
\copy (UPDATE copydml_test SET t = 'g' WHERE t = 'f' RETURNING id) TO STDOUT;
-- 输出：7

-- 测试 \copy (DELETE) TO，成功
\copy (DELETE FROM copydml_test WHERE t = 'g' RETURNING id) TO STDOUT;
-- 输出：7