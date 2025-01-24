
-- @testpoint: 测试哈希索引是否支持重建分区索引
-- @owner: yuchen

--创建分区表
drop table if exists t_hash_index_0039;
create table t_hash_index_0039(id01 int,id02 char)
partition by range(id02);

--创建哈希索引
create index i_hash_index_0039 on t_hash_index_0039 using hash(id01);

--修改哈希索引(重建分区索引)
REINDEX INDEX i_hash_index_0039;

--删除哈希索引
drop index i_hash_index_0039;

--删除表
drop table t_hash_index_0039 cascade;
