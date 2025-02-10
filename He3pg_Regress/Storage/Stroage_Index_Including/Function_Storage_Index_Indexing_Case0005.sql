-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 创建表并尝试添加包含列的主键约束
CREATE TABLE tbl_include_box_pk (c1 int, c2 int, c3 int, c4 box);
INSERT INTO tbl_include_box_pk SELECT 1, 2, 3*x, box('4,4,4,4') FROM generate_series(1,10) AS x;
-- 预期失败：重复键值违反唯一性约束
ALTER TABLE tbl_include_box_pk add PRIMARY KEY (c1, c2) INCLUDE (c3, c4);