-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建模式 testviewschm2，成功
CREATE SCHEMA testviewschm2;

-- 设置搜索路径，成功
SET search_path TO testviewschm2, public;

-- 创建表 t1 和 t2，成功
CREATE TABLE t1 (num int, name text);
CREATE TABLE t2 (num2 int, value text);

-- 创建临时表 tt，成功
CREATE TEMP TABLE tt (num2 int, value text);

-- 创建视图 nontemp1，成功（非临时）
CREATE VIEW nontemp1 AS SELECT * FROM t1 CROSS JOIN t2;

-- 创建视图 temporal1，成功（临时）
CREATE VIEW temporal1 AS SELECT * FROM t1 CROSS JOIN tt;
NOTICE:  view "temporal1" will be a temporary view

-- 创建视图 nontemp2，成功（非临时）
CREATE VIEW nontemp2 AS SELECT * FROM t1 INNER JOIN t2 ON t1.num = t2.num2;

-- 创建视图 temporal2，成功（临时）
CREATE VIEW temporal2 AS SELECT * FROM t1 INNER JOIN tt ON t1.num = tt.num2;
NOTICE:  view "temporal2" will be a temporary view

-- 创建视图 nontemp3，成功（非临时）
CREATE VIEW nontemp3 AS SELECT * FROM t1 LEFT JOIN t2 ON t1.num = t2.num2;

-- 创建视图 temporal3，成功（临时）
CREATE VIEW temporal3 AS SELECT * FROM t1 LEFT JOIN tt ON t1.num = tt.num2;
NOTICE:  view "temporal3" will be a temporary view

-- 创建视图 nontemp4，成功（非临时）
CREATE VIEW nontemp4 AS SELECT * FROM t1 LEFT JOIN t2 ON t1.num = t2.num2 AND t2.value = 'xxx';

-- 创建视图 temporal4，成功（临时）
CREATE VIEW temporal4 AS SELECT * FROM t1 LEFT JOIN tt ON t1.num = tt.num2 AND tt.value = 'xxx';
NOTICE:  view "temporal4" will be a temporary view