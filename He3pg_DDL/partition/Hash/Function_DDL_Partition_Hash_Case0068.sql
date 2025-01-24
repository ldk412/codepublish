-- @testpoint: Hash分区表不对表进行压缩
-- @owner: fanfada

--step1：创建hash分区表 expect：成功
drop table if exists t_partition_hash_0068_01;
-- 创建主表（分区表）
create table t_partition_hash_0068_01
(
    id   int,
    name varchar(100),
    age  int
) partition by hash (id);
-- 按 id 字段哈希分区

-- 创建分区 p1
create table p1 partition of t_partition_hash_0068_01 for values with (modulus 2, remainder 0);

-- 创建分区 p2
create table p2 partition of t_partition_hash_0068_01 for values with (modulus 2, remainder 1);


--step2：插入数据 expect：成功插入1000条数据
do
$$
    begin
        for i in 1..1000
            loop
                insert into t_partition_hash_0068_01 values (1, '张三', 26);
            end loop;
    end;
$$;
/

--step3：查询数据 expect：成功展示数据数量为1000
select count(*)
from t_partition_hash_0068_01;

--step4：清理环境 expect：成功
drop table if exists t_partition_hash_0068_01;
