
-- @testpoint: 测试创建分区哈希索引时，分区索引命名规范与否的影响，部分step合理报错
-- @owner: yuchen

--创建表
drop table if exists t_hash_index_0067;
create table t_hash_index_0067(id01 char(20),id02 char)
partition by range(id02);

--创建分区哈希索引
create index i_hash_index_0067_01 on t_hash_index_0067 using hash(id02);
create index i_hash_index_0067_02 on t_hash_index_0067 using hash(id02);

--删除哈希索引
drop index if exists i_hash_index_0067_01 cascade;
drop index if exists i_hash_index_0067_02 cascade;

--删除表、表空间
drop table t_hash_index_0067 cascade;
