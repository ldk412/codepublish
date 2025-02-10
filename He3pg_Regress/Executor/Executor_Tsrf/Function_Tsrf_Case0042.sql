-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- 相关子查询中的 tSRF，引用外部表
SELECT (SELECT generate_series(1, 3) LIMIT 1 OFFSET few.id) FROM few;

-- 相关子查询中的 tSRF，引用外部 SRF
SELECT (SELECT generate_series(1, 3) LIMIT 1 OFFSET g.i) FROM generate_series(0, 3) g(i);