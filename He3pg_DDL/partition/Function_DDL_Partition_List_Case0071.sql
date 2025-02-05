-- @owner: guochongtao
-- @testpoint: List分区表结合表约束unique,部分测试点合理报错

--step1:创建list分区表,结合表约束;expect:成功
DROP TABLE IF EXISTS t_partition_list_0071;

CREATE TABLE t_partition_list_0071 (
    id      INT,
    age     INT,
    number  INT,
    text    VARCHAR(2000), 
    UNIQUE (id, age, number) 
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0071_p1 PARTITION OF t_partition_list_0071 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0071_p2 PARTITION OF t_partition_list_0071 FOR VALUES IN (20);

-- step2: 插入数据; expect: 合理报错
-- 插入满足约束的数据
INSERT INTO t_partition_list_0071 VALUES (10, 10, 10, 'hahahahah');

-- 插入满足约束的数据
INSERT INTO t_partition_list_0071 VALUES (20, 10, -10, 'hahahahah');

-- 插入违反约束的数据，(id, age, number) 的值重复
INSERT INTO t_partition_list_0071 VALUES (10, 10, 10, 'hahahahah');

-- step3: 查看数据; expect: 成功
SELECT * FROM t_partition_list_0071 ORDER BY id DESC;

-- step4: 清理环境
DROP TABLE IF EXISTS t_partition_list_0071;
