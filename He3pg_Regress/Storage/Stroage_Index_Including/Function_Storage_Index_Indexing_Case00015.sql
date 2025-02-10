-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 测试不同访问方法对包含列的支持
CREATE TABLE tbl (c1 int, c2 int, c3 box, c4 box);
-- 预期失败：BRIN 不支持包含列
CREATE INDEX on tbl USING brin(c1, c2) INCLUDE (c3, c4);
-- 预期失败：GIST 不支持包含列
CREATE INDEX on tbl USING gist(c3) INCLUDE (c4);
-- 预期失败：SPGIST 不支持包含列
CREATE INDEX on tbl USING spgist(c3) INCLUDE (c4);
-- 预期失败：GIN 不支持包含列
CREATE INDEX on tbl USING gin(c1, c2) INCLUDE (c3, c4);
-- 预期失败：HASH 不支持包含列
CREATE INDEX on tbl USING hash(c1, c2) INCLUDE (c3, c4);
-- 预期失败：RTREE 不支持包含列
CREATE INDEX on tbl USING rtree(c1, c2) INCLUDE (c3, c4);
-- B-tree 支持包含列
CREATE INDEX on tbl USING btree(c1, c2) INCLUDE (c3, c4);
DROP TABLE tbl;