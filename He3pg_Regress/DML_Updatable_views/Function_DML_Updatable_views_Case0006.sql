-- @testpoint: Regress, Function, DML_Updatable_views, 创建带有条件规则的视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (a int PRIMARY KEY, b text DEFAULT 'Unspecified');
INSERT INTO base_tbl SELECT i, 'Row ' || i FROM generate_series(-2, 2) g(i);

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view16 AS SELECT a, b FROM base_tbl;

-- step3: 创建条件规则; expect: 成功
CREATE RULE rw_view16_ins_rule AS ON INSERT TO rw_view16
    WHERE NEW.a > 0 DO INSTEAD INSERT INTO base_tbl VALUES (NEW.a, NEW.b);

CREATE RULE rw_view16_upd_rule AS ON UPDATE TO rw_view16
    WHERE OLD.a > 0 DO INSTEAD UPDATE base_tbl SET b = NEW.b WHERE a = OLD.a;

CREATE RULE rw_view16_del_rule AS ON DELETE TO rw_view16
    WHERE OLD.a > 0 DO INSTEAD DELETE FROM base_tbl WHERE a = OLD.a;

-- step4: 测试插入; expect: 只有满足条件的插入成功

INSERT INTO rw_view16 (a, b) VALUES (-3, 'Row -3'); -- 应该失败

-- step5: 查询表; expect: 插入成功
SELECT * FROM base_tbl;

-- 预期结果：
-- a  |  b
-- ----+---------
-- -2 | Row -2
-- -1 | Row -1
-- 0  | Row 0
-- 1  | Row 1
-- 2  | Row 2
-- 3  | Row 3

-- step6: 清理表和视图; expect: 成功
DROP VIEW rw_view16;
DROP TABLE base_tbl;