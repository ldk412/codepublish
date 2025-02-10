-- @testpoint: Regress, Function, SQL_Join, 验证大元组的Hash Join行为
-- @owner: sunhuiying 
--step1: 创建表
CREATE TABLE wide (id INT, t TEXT);
INSERT INTO wide SELECT generate_series(1, 2), rpad('', 320000, 'x');

--step2: 查询数据
EXPLAIN (COSTS OFF)
SELECT length(max(s.t))
FROM wide LEFT JOIN (SELECT id, coalesce(t, '') || '' AS t FROM wide) s USING (id);

SELECT length(max(s.t))
FROM wide LEFT JOIN (SELECT id, coalesce(t, '') || '' AS t FROM wide) s USING (id);

--step3: 清理表
DROP TABLE wide;