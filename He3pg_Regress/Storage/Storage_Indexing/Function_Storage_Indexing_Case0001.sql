-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen
-- 预期成功：创建分区表并验证自动创建索引
create table idxpart (a int, b int, c text) partition by range (a);
create table idxpart1 partition of idxpart for values from (0) to (10);
create table idxpart2 partition of idxpart for values from (10) to (100)
    partition by range (b);
create table idxpart21 partition of idxpart2 for values from (0) to (100);
create index on idxpart (a);
select relname, relkind, inhparent::regclass
from pg_class left join pg_index ix on (indexrelid = oid)
              left join pg_inherits on (ix.indexrelid = inhrelid)
where relname like 'idxpart%' order by relname;
drop table idxpart;