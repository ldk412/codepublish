-- @testpoint: Regress, Function, DML_Updatable_views, 视图的整行引用
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE uv_iocu_tab (a int UNIQUE, b text);

-- step2: 创建视图; expect: 成功
CREATE VIEW uv_iocu_view AS
    SELECT b AS bb, a AS aa, uv_iocu_tab::text AS cc FROM uv_iocu_tab;

-- step3: 插入数据; expect: 成功
INSERT INTO uv_iocu_view (aa, bb) VALUES (1, 'x');

-- step4: 测试 `ON CONFLICT DO UPDATE`; expect: 成功
EXPLAIN (COSTS OFF)
INSERT INTO uv_iocu_view (aa, bb) VALUES (1, 'y')
ON CONFLICT (aa) DO UPDATE SET bb = 'Rejected: ' || excluded.*
WHERE excluded.aa > 0 AND excluded.bb != '' AND excluded.cc IS NOT NULL;

INSERT INTO uv_iocu_view (aa, bb) VALUES (1, 'y')
ON CONFLICT (aa) DO UPDATE SET bb = 'Rejected: ' || excluded.*
WHERE excluded.aa > 0 AND excluded.bb != '' AND excluded.cc IS NOT NULL;

SELECT * FROM uv_iocu_view;

-- step5: 测试省略基表列; expect: 成功
DELETE FROM uv_iocu_view;
INSERT INTO uv_iocu_view (aa, bb) VALUES (1, 'x');
INSERT INTO uv_iocu_view (aa) VALUES (1)
ON CONFLICT (aa) DO UPDATE SET bb = 'Rejected: ' || excluded.*;

SELECT * FROM uv_iocu_view;

-- step6: 修改表和视图的默认值; expect: 成功
ALTER TABLE uv_iocu_tab ALTER COLUMN b SET DEFAULT 'table default';
INSERT INTO uv_iocu_view (aa) VALUES (1)
ON CONFLICT (aa) DO UPDATE SET bb = 'Rejected: ' || excluded.*;

SELECT * FROM uv_iocu_view;

ALTER VIEW uv_iocu_view ALTER COLUMN bb SET DEFAULT 'view default';
INSERT INTO uv_iocu_view (aa) VALUES (1)
ON CONFLICT (aa) DO UPDATE SET bb = 'Rejected: ' || excluded.*;

SELECT * FROM uv_iocu_view;

-- step7: 测试更新不可更新的列; expect: 失败
INSERT INTO uv_iocu_view (aa) VALUES (1)
ON CONFLICT (aa) DO UPDATE SET cc = 'XXX';

-- step8: 清理表和视图; expect: 成功
DROP VIEW uv_iocu_view;
DROP TABLE uv_iocu_tab;