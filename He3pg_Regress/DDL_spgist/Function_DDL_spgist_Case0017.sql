-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_text_tbl;
--创建表 spgist_text_tbl，成功
create table spgist_text_tbl(id int4, t text);


-- 测试用例：插入更多数据，测试节点分裂，成功
insert into spgist_text_tbl (id, t)
select -g, 'f' || repeat('o', 100-g) || 'surprise' from generate_series(1, 100) g;

--清理资源，成功
drop table if exists spgist_text_tbl;