-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 禁用顺序扫描和位图扫描，成功
SET enable_seqscan = off;
SET enable_bitmapscan = off;

-- 创建B树索引，成功
CREATE  INDEX enumtest_btree ON enumtest USING btree (col);

-- 使用索引进行查询，成功
SELECT * FROM enumtest WHERE col = 'orange';
SELECT * FROM enumtest WHERE col <> 'orange' ORDER BY col;
SELECT * FROM enumtest WHERE col > 'yellow' ORDER BY col;
SELECT * FROM enumtest WHERE col >= 'yellow' ORDER BY col;
SELECT * FROM enumtest WHERE col < 'green' ORDER BY col;
SELECT * FROM enumtest WHERE col <= 'green' ORDER BY col;

-- 使用索引进行聚合查询，成功
SELECT min(col) FROM enumtest;
SELECT max(col) FROM enumtest;
SELECT max(col) FROM enumtest WHERE col < 'green';

-- 删除B树索引，成功
DROP INDEX enumtest_btree;

-- 恢复默认扫描设置，成功
RESET enable_seqscan;
RESET enable_bitmapscan;


