-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建表 viewtest_tbl，成功
CREATE TABLE viewtest_tbl (a int, b int);

-- 插入数据到 viewtest_tbl，成功
COPY viewtest_tbl FROM stdin;

-- 创建或替换视图 viewtest，成功
CREATE OR REPLACE VIEW viewtest AS
	SELECT * FROM viewtest_tbl;

-- 创建或替换视图 viewtest，成功
CREATE OR REPLACE VIEW viewtest AS
	SELECT * FROM viewtest_tbl WHERE a > 10;

-- 查询视图 viewtest，成功
SELECT * FROM viewtest;
-- 输出：
--  a  | b  
-- ----+----
--  15 | 20
--  20 | 25
-- (2 rows)

-- 创建或替换视图 viewtest，成功
CREATE OR REPLACE VIEW viewtest AS
	SELECT a, b FROM viewtest_tbl WHERE a > 5 ORDER BY b DESC;

-- 查询视图 viewtest，成功
SELECT * FROM viewtest;
-- 输出：
--  a  | b  
-- ----+----
--  20 | 25
--  15 | 20
--  10 | 15
-- (3 rows)

-- 尝试创建或替换视图 viewtest，失败（不能删除视图列）
-- 预期失败：不能从视图中删除列
CREATE OR REPLACE VIEW viewtest AS
	SELECT a FROM viewtest_tbl WHERE a <> 20;
ERROR:  cannot drop columns from view

-- 尝试创建或替换视图 viewtest，失败（不能更改视图列名）
-- 预期失败：不能将视图列 "a" 的名称从 "a" 更改为 "?column?"
CREATE OR REPLACE VIEW viewtest AS
	SELECT 1, * FROM viewtest_tbl;
ERROR:  cannot change name of view column "a" to "?column?"

-- 尝试创建或替换视图 viewtest，失败（不能更改视图列的数据类型）
-- 预期失败：不能将视图列 "b" 的数据类型从 integer 更改为 numeric
CREATE OR REPLACE VIEW viewtest AS
	SELECT a, b::numeric FROM viewtest_tbl;
ERROR:  cannot change data type of view column "b" from integer to numeric

-- 创建或替换视图 viewtest，成功
CREATE OR REPLACE VIEW viewtest AS
	SELECT a, b, 0 AS c FROM viewtest_tbl;

-- 删除视图 viewtest 和表 viewtest_tbl，成功
DROP VIEW viewtest;
DROP TABLE viewtest_tbl;