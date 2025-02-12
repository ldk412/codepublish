-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin

--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_point_tbl;
-- 创建表 spgist_point_tbl，成功
create table spgist_point_tbl(id int4, p point);


-- 测试用例：执行 vacuum 操作，成功
vacuum spgist_point_tbl;

--清理资源，成功
drop table if exists spgist_point_tbl;