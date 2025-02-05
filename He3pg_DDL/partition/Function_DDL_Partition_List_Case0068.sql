-- @owner: guochongtao
-- @testpoint: List分区表结合列约束not null,部分测试点合理报错

--step1:创建list分区表,结合列约束;expect:成功
DROP TABLE IF EXISTS t_partition_list_0068;

CREATE TABLE t_partition_list_0068 (
    id      INT,
    age     INT NOT NULL,  
    number  INT,
    text    VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0068_p1 PARTITION OF t_partition_list_0068 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0068_p2 PARTITION OF t_partition_list_0068 FOR VALUES IN (20);

-- step2: 插入数据; expect: 合理报错
-- 插入完整数据，应该成功
INSERT INTO t_partition_list_0068 VALUES (10, 10, 10, 'hahahahah');

-- 插入数据时省略 age 列，应该报错
INSERT INTO t_partition_list_0068 (id, number, text) VALUES (10, 10, 'hahahahah');

-- step3: 查看数据
SELECT * FROM t_partition_list_0068;

-- step4: 清理环境
DROP TABLE IF EXISTS t_partition_list_0068;
