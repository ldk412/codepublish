-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_box_tbl;
-- 创建表 spgist_box_tbl，成功
create table spgist_box_tbl(id serial, b box);


-- 测试用例：创建 SP-GiST 索引 spgist_box_idx，成功
create index spgist_box_idx on spgist_box_tbl using spgist (b);

--清理资源，成功
drop table if exists spgist_box_tbl;