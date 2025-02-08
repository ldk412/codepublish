-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen

-- 不自动附加不兼容的索引(预期成功)
create table idxpart (a int, b int) partition by range (a);
create table idxpart1 (a int, b int);
create index on idxpart1 using hash (a);
create index on idxpart1 (a) where b > 1;
create index on idxpart1 ((a + 0));
create index on idxpart1 (a, a);
create index on idxpart (a);
alter table idxpart attach partition idxpart1 for values from (0) to (1000);
select * from idxpart1;
drop table idxpart;