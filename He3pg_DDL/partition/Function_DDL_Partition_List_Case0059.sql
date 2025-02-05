-- @owner: guochongtao
-- @testpoint: List分区表结合列约束（default）默认值和数据类型匹配

--step01:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0059;

-- 创建分区表
CREATE TABLE t_partition_list_0059 (
    id        INT, 
    age       INT DEFAULT 123,  -- 默认值必须是整数，去掉引号
    filename  VARCHAR(255),
    text      VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0059_p1 PARTITION OF t_partition_list_0059 FOR VALUES IN (1);
CREATE TABLE t_partition_list_0059_p2 PARTITION OF t_partition_list_0059 FOR VALUES IN (2);

-- step02: 插入数据; expect: 成功
INSERT INTO t_partition_list_0059 (id, filename, text) VALUES (1, '李四', 'list分区');

-- step03: 查看数据; expect: 成功
SELECT * FROM t_partition_list_0059 ORDER BY id ASC;

-- step04: 清理数据; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0059;
