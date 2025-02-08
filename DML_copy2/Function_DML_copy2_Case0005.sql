-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 创建没有 OIDs 的表，成功
CREATE TABLE no_oids (
	a int,
	b int
) WITHOUT OIDS;

-- 插入数据，成功
INSERT INTO no_oids (a, b) VALUES (5, 10);
INSERT INTO no_oids (a, b) VALUES (20, 30);

-- 预期失败：表没有 OIDs
COPY no_oids FROM stdin WITH OIDS;
ERROR:  table "no_oids" does not have OIDs

COPY no_oids TO stdout WITH OIDS;
ERROR:  table "no_oids" does not have OIDs