
-- @testpoint: 测试哈希索引是否支持重命名
-- @owner: yuchen

--创建表
drop table if exists t_hash_index_0036;
create table t_hash_index_0036(id01 float(4),id02 char)
partition by range(id02);
--创建哈希索引
create index i_hash_index_0036 on t_hash_index_0036 using hash(id02);

--修改哈希索引(重命名索引分区)
alter index i_hash_index_0036 rename to index_p00;

--删除哈希索引
drop index if exists i_hash_index_0036;

--删除表、表空间；
drop table t_hash_index_0036 cascade;
