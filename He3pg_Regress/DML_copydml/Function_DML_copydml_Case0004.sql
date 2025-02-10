-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 预期失败：COPY 查询必须包含 RETURNING 子句
COPY (INSERT INTO copydml_test DEFAULT VALUES) TO STDOUT;
ERROR:  COPY query must have a RETURNING clause

-- 预期失败：COPY 查询必须包含 RETURNING 子句
COPY (UPDATE copydml_test SET t = 'g') TO STDOUT;
ERROR:  COPY query must have a RETURNING clause

-- 预期失败：COPY 查询必须包含 RETURNING 子句
COPY (DELETE FROM copydml_test) TO STDOUT;
ERROR:  COPY query must have a RETURNING clause