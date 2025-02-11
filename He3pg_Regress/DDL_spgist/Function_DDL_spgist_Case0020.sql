-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);
-- 创建 SP-GiST 索引 spgist_point_idx，成功
create index spgist_point_idx on spgist_point_tbl using spgist(p) with (fillfactor = 75);



-- 测试用例：修改现有索引的 fillfactor 值，成功
alter index spgist_point_idx set (fillfactor = 90);


--清理资源，成功
drop table if exists spgist_text_tbl;