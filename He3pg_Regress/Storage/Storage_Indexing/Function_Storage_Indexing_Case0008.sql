-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen

-- 分区索引的删除行为(预期成功)
create table idxpart (a int) partition by range (a);
create index on idxpart (a);
create table idxpart1 partition of idxpart for values from (0) to (10);
-- 预期失败：不能删除分区索引，因为父索引需要它
drop index idxpart1_a_idx;
-- 删除父索引，同时删除分区索引(预期成功)
drop index idxpart_a_idx;
select relname, relkind from pg_class
where relname like 'idxpart%' order by relname;
create index on idxpart (a);
-- 删除分区表，同时删除分区索引(预期成功)
drop table idxpart1;
select relname, relkind from pg_class
where relname like 'idxpart%' order by relname;
drop table idxpart;