
-- @testpoint: 测试修改哈希索引索引名
-- @owner: yuchen

--创建分区表
drop table if exists t_hash_index_0037;
create table t_hash_index_0037(id01 float(4),id02 char)
partition by range(id02);
--创建哈希索引
create index i_hash_index_0037 on t_hash_index_0037 using hash(id02);

--修改哈希索引(旧分区索引名存在);expect:成功
alter index i_hash_index_0037 rename to index_p00;

--修改哈希索引(旧分区索引名不存在);expect:失败
alter index i_hash_index_0037 rename to index_p00;

--删除哈希索引
drop index if exists i_hash_index_0037;

--删除表、表空间；
drop table t_hash_index_0037 cascade;
