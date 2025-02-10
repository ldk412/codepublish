-- @testpoint: Regress, Function, DML_Updatable_views, CREATE OR REPLACE VIEW 转换为可更新视图
-- @owner: sunhuiying 
-- step1: 创建表; expect: 成功
CREATE TEMP TABLE t1 (a int, b text);

-- step2: 创建视图; expect: 成功
CREATE VIEW v1 AS SELECT null::int AS a;

-- step3: 替换视图为可更新视图; expect: 成功
CREATE OR REPLACE VIEW v1 AS SELECT * FROM t1 WHERE a > 0 WITH CHECK OPTION;

-- step4: 测试插入数据; expect: 成功
INSERT INTO v1 VALUES (1, 'ok'); -- ok
INSERT INTO v1 VALUES (-1, 'invalid'); -- should fail

-- 预期结果：
-- 插入 (1, 'ok') 成功
-- 插入 (-1, 'invalid') 失败

-- step5: 清理表和视图; expect: 成功
DROP VIEW v1;
DROP TABLE t1;