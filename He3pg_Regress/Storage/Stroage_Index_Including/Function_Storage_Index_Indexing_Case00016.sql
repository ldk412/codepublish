-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 测试更新和删除包含列索引表中的值
CREATE TABLE tbl (c1 int, c2 int, c3 int, c4 box);
INSERT INTO tbl SELECT x, 2*x, 3*x, box('4,4,4,4') FROM generate_series(1,10) AS x;
CREATE UNIQUE INDEX tbl_idx_unique ON tbl using btree(c1, c2) INCLUDE (c3,c4);
-- 更新键列
UPDATE tbl SET c1 = 100 WHERE c1 = 2;
-- 更新键列
UPDATE tbl SET c1 = 1 WHERE c1 = 3;
-- 预期失败：重复键值违反唯一性约束
UPDATE tbl SET c2 = 2 WHERE c1 = 1;
-- 更新包含列
UPDATE tbl SET c3 = 1;
-- 删除行
DELETE FROM tbl WHERE c1 = 5 OR c3 = 12;
DROP TABLE tbl;