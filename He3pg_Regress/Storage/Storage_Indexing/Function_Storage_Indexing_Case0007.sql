-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen

-- 预期成功：分区已有索引时不创建重复索引
create table idxpart (a int, b int) partition by range (a, b);
create table idxpart1 partition of idxpart for values from (0, 0) to (10, 10);
create index on idxpart1 (a, b);
create index on idxpart (a, b);
select * from idxpart1;
select relname, relkind, inhparent::regclass
from pg_class left join pg_index ix on (indexrelid = oid)
              left join pg_inherits on (ix.indexrelid = inhrelid)
where relname like 'idxpart%' order by relname;
drop table idxpart;