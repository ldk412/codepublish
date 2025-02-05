-- @owner: guochongtao
-- @testpoint: List分区表结合列约束（default）默认值和数据类型不匹配,合理报错

--step01:创建list分区表，default默认值与数据类型不匹配;expect:合理报错
DROP TABLE IF EXISTS t_partition_list_0058;

-- 创建分区表
CREATE TABLE t_partition_list_0058 (
    id        INT,
    age       INT DEFAULT 'aaa', -- 这里会报错，因为 'aaa' 不能转换为 INT
    filename  VARCHAR(255),
    text      VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0058_p1 PARTITION OF t_partition_list_0058 FOR VALUES IN (1);
CREATE TABLE t_partition_list_0058_p2 PARTITION OF t_partition_list_0058 FOR VALUES IN (2);

DROP TABLE IF EXISTS t_partition_list_0058;