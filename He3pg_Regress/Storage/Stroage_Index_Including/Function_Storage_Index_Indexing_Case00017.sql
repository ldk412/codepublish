-- @testpoint: Regress, Function, Storage_Index_Including
-- @owner: liangjingwen
-- 测试修改列类型
CREATE TABLE tbl (c1 int, c2 int, c3 int, c4 box, UNIQUE(c1, c2) INCLUDE(c3,c4));
INSERT INTO tbl SELECT x, 2*x, 3*x, box('4,4,4,4') FROM generate_series(1,10) AS x;
-- 预期成功：修改键列类型
ALTER TABLE tbl ALTER c1 TYPE bigint;
-- 预期成功：修改包含列类型
ALTER TABLE tbl ALTER c3 TYPE bigint;
select * from tbl;
DROP TABLE tbl;
