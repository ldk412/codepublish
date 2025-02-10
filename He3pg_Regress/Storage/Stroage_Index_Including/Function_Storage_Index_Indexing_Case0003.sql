-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 预期成功：创建表并尝试添加包含列的唯一索引和唯一约束
CREATE TABLE tbl_include_unique2 (c1 int, c2 int, c3 int, c4 box);
INSERT INTO tbl_include_unique2 SELECT 1, 2, 3*x, box('4,4,4,4') FROM generate_series(1,10) AS x;
-- 预期失败：重复键值违反唯一性约束
CREATE UNIQUE INDEX tbl_include_unique2_idx_unique ON tbl_include_unique2 using btree (c1, c2) INCLUDE (c3, c4);
-- 预期失败：重复键值违反唯一性约束
ALTER TABLE tbl_include_unique2 add UNIQUE (c1, c2) INCLUDE (c3, c4);