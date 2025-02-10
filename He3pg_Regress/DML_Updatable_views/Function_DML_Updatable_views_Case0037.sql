-- @testpoint: Regress, Function, DML_Updatable_views, 安全屏障视图
-- @owner: sunhuiying 
-- step1: 创建表并插入数据; expect: 成功
CREATE TEMP TABLE base_tbl (person text, visibility text);
INSERT INTO base_tbl VALUES ('Tom', 'public'), ('Dick', 'private'), ('Harry', 'public');

-- step2: 创建视图; expect: 成功
CREATE VIEW rw_view1 AS
  SELECT person FROM base_tbl WHERE visibility = 'public';

-- step3: 创建函数; expect: 成功
CREATE FUNCTION snoop(anyelement)
RETURNS boolean AS
$$
BEGIN
  RAISE NOTICE 'snooped value: %', $1;
  RETURN true;
END;
$$
LANGUAGE plpgsql COST 0.000001;

CREATE FUNCTION leakproof(anyelement)
RETURNS boolean AS
$$
BEGIN
  RETURN true;
END;
$$
LANGUAGE plpgsql STRICT IMMUTABLE LEAKPROOF;

-- step4: 测试视图操作; expect: 成功
SELECT * FROM rw_view1 WHERE snoop(person);
UPDATE rw_view1 SET person = person WHERE snoop(person);
DELETE FROM rw_view1 WHERE NOT snoop(person);

-- step5: 设置安全屏障; expect: 成功
ALTER VIEW rw_view1 SET (security_barrier = true);

-- step6: 查询元数据; expect: 成功
SELECT table_name, is_insertable_into
FROM information_schema.tables
WHERE table_name = 'rw_view1';

SELECT table_name, is_updatable, is_insertable_into
FROM information_schema.views
WHERE table_name = 'rw_view1';

SELECT table_name, column_name, is_updatable
FROM information_schema.columns
WHERE table_name = 'rw_view1'
ORDER BY ordinal_position;

-- step7: 测试视图操作; expect: 成功
SELECT * FROM rw_view1 WHERE snoop(person);
UPDATE rw_view1 SET person = person WHERE snoop(person);
DELETE FROM rw_view1 WHERE NOT snoop(person);

-- step8: 测试 `EXPLAIN`; expect: 成功
EXPLAIN (costs off) SELECT * FROM rw_view1 WHERE snoop(person);
EXPLAIN (costs off) UPDATE rw_view1 SET person = person WHERE snoop(person);
EXPLAIN (costs off) DELETE FROM rw_view1 WHERE NOT snoop(person);

-- step9: 创建嵌套安全屏障视图; expect: 成功
CREATE VIEW rw_view2 WITH (security_barrier = true) AS
  SELECT * FROM rw_view1 WHERE snoop(person);

-- step10: 查询元数据; expect: 成功
SELECT table_name, is_insertable_into
FROM information_schema.tables
WHERE table_name = 'rw_view2';

SELECT table_name, is_updatable, is_insertable_into
FROM information_schema.views
WHERE table_name = 'rw_view2';

SELECT table_name, column_name, is_updatable
FROM information_schema.columns
WHERE table_name = 'rw_view2'
ORDER BY ordinal_position;

-- step11: 测试视图操作; expect: 成功
SELECT * FROM rw_view2 WHERE snoop(person);
UPDATE rw_view2 SET person = person WHERE snoop(person);
DELETE FROM rw_view2 WHERE NOT snoop(person);

-- step12: 测试 `EXPLAIN`; expect: 成功
EXPLAIN (costs off) SELECT * FROM rw_view2 WHERE snoop(person);
EXPLAIN (costs off) UPDATE rw_view2 SET person = person WHERE snoop(person);
EXPLAIN (costs off) DELETE FROM rw_view2 WHERE NOT snoop(person);

-- step13: 清理表、视图和函数; expect: 成功
DROP TABLE base_tbl CASCADE;


DROP FUNCTION snoop(anyelement);
DROP FUNCTION leakproof(anyelement);