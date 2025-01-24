-- @testpoint: Hash分区表结合关键字USING INDEX TABLESPACE
-- @owner: fanfada

--step1：创建表空间 expect：成功
drop tablespace if exists index_tablespace;

-- he3pg is not support user define tablespace yet，合理报错
create tablespace index_tablespace location 'tablespace/tablespace_1';

--step2：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0070_01;
-- 创建主表（分区表）
create table t_partition_hash_0070_01
(
    id   int,
    name varchar(100),
    primary key (id) -- 为 id 列创建主键约束
) partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p1 partition of t_partition_hash_0070_01 for values with (modulus 2, remainder 0)
    tablespace index_tablespace;
-- 将分区 p1 存储在 index_tablespace

-- 创建分区 p2
create table p2 partition of t_partition_hash_0070_01 for values with (modulus 2, remainder 1)
    tablespace index_tablespace;
-- 将分区 p2 存储在 index_tablespace


--step3：插入数据 expect：成功插入2000条数据
do
$$
    begin
        for i in 1..2000
            loop
                insert into t_partition_hash_0070_01 values (i);
            end loop;
    end;
$$;
/

--step4：验证表空间的索引 expect：表空间中存在索引
select relname
from pg_class t1
where relkind = 'i'
  and reltablespace = ( select oid from pg_tablespace where spcname = 'index_tablespace' );

--step5：清理环境 expect：成功
drop table if exists t_partition_hash_0070_01;
drop tablespace if exists index_tablespace;
