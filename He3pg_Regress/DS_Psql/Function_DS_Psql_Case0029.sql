-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gdesc 命令（查询缓冲区未改变）
SELECT 1 AS x, 'Hello', 2 AS y, true AS "dirty\name"
\gdesc
-- 预期结果：成功，输出表结构
\g
-- 预期结果：成功，输出结果