-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);


-- 测试用例：测试超出范围的 fillfactor 值，失败
create index spgist_point_idx2 on spgist_point_tbl using spgist(p) with (fillfactor = 101);
-- 预期错误：ERROR: value 101 out of bounds for option "fillfactor"
-- DETAIL: Valid values are between "10" and "100".

--清理资源，成功
drop table if exists spgist_point_tbl;