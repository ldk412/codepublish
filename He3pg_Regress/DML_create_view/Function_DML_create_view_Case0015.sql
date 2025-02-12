-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建表 tbl1, tbl2, tbl3, tbl4, tmptbl，成功
CREATE TABLE tbl1 (a int, b int);
CREATE TABLE tbl2 (c int, d int);
CREATE TABLE tbl3 (e int, f int);
CREATE TABLE tbl4 (g int, h int);
CREATE TEMP TABLE tmptbl (i int, j int);

-- 创建视图 pubview，成功（在 testviewschm2 模式中）
CREATE VIEW pubview AS SELECT * FROM tbl1 WHERE tbl1.a
BETWEEN (SELECT d FROM tbl2 WHERE c = 1) AND (SELECT e FROM tbl3 WHERE f = 2)
AND EXISTS (SELECT g FROM tbl4 LEFT JOIN tbl3 ON tbl4.h = tbl3.f);

-- 查询 pg_class 表，检查视图存储位置，成功
SELECT count(*) FROM pg_class where relname = 'pubview'
AND relnamespace IN (SELECT OID FROM pg_namespace WHERE nspname = 'testviewschm2');
-- 输出：
--  count 
--  -------
--       1
-- (1 row)