-- @testpoint: Regress, Function, DML_Updatable_views, INSERT .. ON CONFLICT DO UPDATE 与视图列
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE uv_iocu_tab (a text UNIQUE, b float);

-- step2: 插入数据; expect: 成功
INSERT INTO uv_iocu_tab VALUES ('xyxyxy', 0);

-- step3: 创建视图; expect: 成功
CREATE VIEW uv_iocu_view AS
    SELECT b, b + 1 AS c, a, '2.0'::text AS two FROM uv_iocu_tab;

-- step4: 测试 `ON CONFLICT DO UPDATE`; expect: 成功
INSERT INTO uv_iocu_view (a, b) VALUES ('xyxyxy', 1)
ON CONFLICT (a) DO UPDATE SET b = uv_iocu_view.b;

SELECT * FROM uv_iocu_tab;

INSERT INTO uv_iocu_view (a, b) VALUES ('xyxyxy', 1)
ON CONFLICT (a) DO UPDATE SET b = excluded.b;

SELECT * FROM uv_iocu_tab;

-- step5: 测试视图列的更新; expect: 成功
INSERT INTO uv_iocu_view (a, b) VALUES ('xyxyxy', 3)
ON CONFLICT (a) DO UPDATE SET b = CAST(excluded.two AS float);

SELECT * FROM uv_iocu_tab;

-- step6: 测试条件更新; expect: 成功
EXPLAIN (COSTS OFF)
INSERT INTO uv_iocu_view (a, b) VALUES ('xyxyxy', 3)
ON CONFLICT (a) DO UPDATE SET b = excluded.b WHERE excluded.c > 0;

INSERT INTO uv_iocu_view (a, b) VALUES ('xyxyxy', 3)
ON CONFLICT (a) DO UPDATE SET b = excluded.b WHERE excluded.c > 0;

SELECT * FROM uv_iocu_tab;

-- step7: 清理表和视图; expect: 成功
DROP VIEW uv_iocu_view;
DROP TABLE uv_iocu_tab;