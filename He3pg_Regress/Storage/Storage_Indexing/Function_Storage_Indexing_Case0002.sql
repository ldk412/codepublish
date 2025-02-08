-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen
-- 预期失败：并发创建索引失败
create table idxpart (a int, b int, c text) partition by range (a);
create table idxpart1 partition of idxpart for values from (0) to (10);
-- 预期失败：不能在分区表上并发创建索引
create index concurrently on idxpart (a);
drop table idxpart;