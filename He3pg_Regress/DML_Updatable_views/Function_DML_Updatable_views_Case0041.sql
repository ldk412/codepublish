-- @testpoint: Regress, Function, DML_Updatable_views, 分区表上的可更新视图
-- @owner: sunhuiying 
--- step1: 创建分区表; expect: 成功
CREATE TEMP TABLE uv_pt (a int, b int NOT NULL, v varchar) PARTITION BY RANGE (a, b);
CREATE TEMP TABLE uv_pt1 (a int, b int NOT NULL, v varchar) PARTITION BY RANGE (b);
CREATE TEMP TABLE uv_pt11 (a int, b int NOT NULL, v varchar);
ALTER TABLE uv_pt ATTACH PARTITION uv_pt1 FOR VALUES FROM (1, 2) TO (1, 10);
ALTER TABLE uv_pt1 ATTACH PARTITION uv_pt11 FOR VALUES FROM (2) TO (5);

-- step2: 创建视图; expect: 成功
CREATE VIEW uv_ptv AS SELECT * FROM uv_pt;

-- step3: 测试视图的可更新性; expect: 成功
SELECT (relkind = 'r') AS is_updatable
FROM pg_class
WHERE oid = 'uv_pt'::regclass;

SELECT column_name, is_updatable
FROM information_schema.columns
WHERE table_name = 'uv_ptv';

-- step4: 插入数据到视图; expect: 成功
INSERT INTO uv_ptv VALUES (1, 2, 'Test');
SELECT tableoid::regclass, * FROM uv_pt;

-- step5: 创建带有 `WITH CHECK OPTION` 的视图; expect: 成功
CREATE VIEW uv_ptv_wco AS SELECT * FROM uv_pt WHERE a = 0 WITH CHECK OPTION;

-- step6: 测试插入数据; expect: 成功
--INSERT INTO uv_ptv_wco VALUES (0, 2, 'Test WCO');

-- step7: 清理表和视图; expect: 成功
DROP VIEW uv_ptv, uv_ptv_wco;
DROP TABLE uv_pt, uv_pt1, uv_pt11 CASCADE;