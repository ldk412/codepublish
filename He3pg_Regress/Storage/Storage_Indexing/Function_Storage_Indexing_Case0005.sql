-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen
-- 无索引的表附加为分区表时自动创建索引（预期成功）
create table idxpart (a int, b int, c text) partition by range (a);
create index idxparti on idxpart (a);
create index idxparti2 on idxpart (b, c);
create table idxpart1 (like idxpart);
alter table idxpart attach partition idxpart1 for values from (0) to (10);
select * from idxpart1;
drop table idxpart;