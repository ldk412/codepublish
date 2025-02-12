-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_text_tbl;
--创建表 spgist_text_tbl，成功
create table spgist_text_tbl(id int4, t text);


--测试用例：创建 SP-GiST 索引 spgist_text_idx，成功
create index spgist_text_idx on spgist_text_tbl using spgist(t);

--清理资源，成功
drop table if exists spgist_text_tbl;