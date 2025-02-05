-- @owner: guochongtao
-- @testpoint: List分区表结合表约束primary key,部分测试点合理报错

--step1:创建list分区表,结合表约束;expect:成功
DROP TABLE IF EXISTS t_partition_list_0072;

CREATE TABLE t_partition_list_0072 (
    id      INT,
    age     INT PRIMARY KEY,
    number  INT,
    text    VARCHAR(2000)
)
PARTITION BY LIST (age);

-- 创建分区
CREATE TABLE t_partition_list_0072_p1 PARTITION OF t_partition_list_0072 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0072_p2 PARTITION OF t_partition_list_0072 FOR VALUES IN (20);

-- step2: 插入数据;
INSERT INTO t_partition_list_0072 VALUES (10, 10, 10, 'hahahahah');

-- 插入违反约束的数据，(age) 的值重复, expect: 合理报错
INSERT INTO t_partition_list_0072 VALUES (20, 10, -10, 'hahahahah');

-- step3: 查看数据; expect: 成功
SELECT * FROM t_partition_list_0072 ORDER BY id DESC;

-- step4: 清理环境
DROP TABLE IF EXISTS t_partition_list_0072;