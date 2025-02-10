-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试查询缓冲区
SELECT 1;
\p
SELECT 2 \r
    \p
SELECT 3 \p
UNION SELECT 4 \p
UNION SELECT 5
ORDER BY 1;
\r
\p
-- 预期结果：成功，输出查询内容