-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen
-- 预期成功：附加或分离分区索引失败
create table idxpart (a int, b int, c text) partition by range (a);
create table idxpart1 partition of idxpart for values from (0) to (10);
create index idxpart_c on only idxpart (c);
create index idxpart1_c on idxpart1 (c);
-- 预期失败：不能将索引附加到表
alter table idxpart_c attach partition idxpart1_c for values from (10) to (20);
-- 预期失败：不能从索引分离分区
alter table idxpart_c detach partition idxpart1_c;
drop table idxpart;