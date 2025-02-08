-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 插入更多数据并验证空间占用，预期成功
INSERT INTO wi SELECT i+3, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+2, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+8, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+6, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+22, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+16, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+60, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+44, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+164, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+120, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+448, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+328, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+1224, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+896, n1, n2, n3, n4, n5, n6, n7 FROM wi;  -- 插入数据
INSERT INTO wo SELECT i+3344, n1, n2, n3, n4, n5, n6, n7 FROM wo;  -- 插入数据
INSERT INTO wi SELECT i+2448, n1, n2, n3, n4, n5, n6, n7 FROM wo WHERE i <= 2448;  -- 插入数据
VACUUM ANALYZE wi;  -- 分析表
VACUUM ANALYZE wo;  -- 分析表
SELECT min(relpages) < max(relpages), min(reltuples) - max(reltuples)
FROM pg_class
WHERE relname IN ('wi', 'wo');  -- 验证空间占用