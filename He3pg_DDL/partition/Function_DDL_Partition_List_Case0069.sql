-- @owner: guochongtao
-- @testpoint: List分区表结合表约束check,list分区表结合列约束check，部分测试点合理报错

--step1:创建list分区表,结合表约束;expect:成功
DROP TABLE IF EXISTS t_partition_list_0069_01;

CREATE TABLE t_partition_list_0069_01 (
    id      INT,
    age     INT,
    number  INT,
    text    VARCHAR(2000),
    CHECK (age > 0 AND number > 0)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0069_01_p1 PARTITION OF t_partition_list_0069_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0069_01_p2 PARTITION OF t_partition_list_0069_01 FOR VALUES IN (20);

-- step2: 插入数据; expect: 合理报错
INSERT INTO t_partition_list_0069_01 VALUES (10, 10, 10, 'hahahahah');

-- 插入违反约束的数据，age < 0
INSERT INTO t_partition_list_0069_01 VALUES (10, -1, 10, 'hahahahah');

-- 插入违反约束的数据，number < 0
INSERT INTO t_partition_list_0069_01 VALUES (10, 10, -10, 'hahahahah');

-- 插入违反约束的数据，age < 0 和 number < 0
INSERT INTO t_partition_list_0069_01 VALUES (10, -10, -10, 'hahahahah');

-- step3: 查看数据
SELECT * FROM t_partition_list_0069_01;

-- step4: 创建list分区表,结合列约束; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0069_02;

CREATE TABLE t_partition_list_0069_02 (
    id      INT,
    age     INT CHECK (age > 0),
    number  INT,
    text    VARCHAR(2000)
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0069_02_p1 PARTITION OF t_partition_list_0069_02 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0069_02_p2 PARTITION OF t_partition_list_0069_02 FOR VALUES IN (20);

-- step5: 插入数据; expect: 合理报错
INSERT INTO t_partition_list_0069_02 VALUES (10, 10, 10, 'hahahahah');

-- 插入违反约束的数据，age < 0
INSERT INTO t_partition_list_0069_02 VALUES (10, -10, 10, 'hahahahah');

-- 插入违反约束的数据，age = 0
INSERT INTO t_partition_list_0069_02 VALUES (10, 0, 10, 'hahahahah');

-- step6: 查看数据
SELECT * FROM t_partition_list_0069_02;

-- step7: 清理环境
DROP TABLE IF EXISTS t_partition_list_0069_01;
DROP TABLE IF EXISTS t_partition_list_0069_02;


