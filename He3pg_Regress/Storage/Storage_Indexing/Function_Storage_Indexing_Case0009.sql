-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen

-- 预期成功：ALTER INDEX .. ATTACH 的错误情况
create table idxpart (a int, b int) partition by range (a, b);
create table idxpart1 partition of idxpart for values from (0, 0) to (10, 10);
create index idxpart_a_b_idx on only idxpart (a, b);
create index idxpart1_a_b_idx on idxpart1 (a, b);
create index idxpart1_tst1 on idxpart1 (b, a);
create index idxpart1_tst2 on idxpart1 using hash (a);
create index idxpart1_tst3 on idxpart1 (a, b) where a > 10;
-- 预期失败：不能将索引附加到表
alter index idxpart attach partition idxpart1;
-- 预期失败：不能将索引附加到表
alter index idxpart_a_b_idx attach partition idxpart1;
-- 预期失败：不能将索引附加到自身
alter index idxpart_a_b_idx attach partition idxpart_a_b_idx;
-- 预期失败：关系不存在
alter index idxpart_a_b_idx attach partition idxpart1_b_idx;
-- 预期失败：索引定义不匹配
alter index idxpart_a_b_idx attach partition idxpart1_tst1;
-- 预期失败：索引定义不匹配
alter index idxpart_a_b_idx attach partition idxpart1_tst2;
-- 预期失败：索引定义不匹配
alter index idxpart_a_b_idx attach partition idxpart1_tst3;
-- 预期成功
alter index idxpart_a_b_idx attach partition idxpart1_a_b_idx;
drop table idxpart;