-- @testpoint: Regress, Function, SQL_Join, 验证全外连接的匹配和非匹配记录
-- @owner: sunhuiying 
--step1: 创建表
CREATE TABLE simple (id INT);
INSERT INTO simple SELECT generate_series(1, 20000);

--step2: 查询数据
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM simple r
FULL OUTER JOIN simple s ON r.id = s.id;

SELECT COUNT(*) FROM simple r
FULL OUTER JOIN simple s ON r.id = s.id;

EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM simple r
FULL OUTER JOIN simple s ON r.id = 0 - s.id;

SELECT COUNT(*) FROM simple r
FULL OUTER JOIN simple s ON r.id = 0 - s.id;

--step3: 清理表
DROP TABLE simple;