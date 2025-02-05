-- @owner: guochongtao
-- @testpoint: List分区表与普通表交换数据（对应信息不一致）合理报错

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0062;

-- 创建分区表
CREATE TABLE t_partition_list_0062 (
    id   INT,
    name VARCHAR(100),
    age  INT
)
PARTITION BY LIST (id);

-- 创建分区
CREATE TABLE t_partition_list_0062_p1 PARTITION OF t_partition_list_0062 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0062_p2 PARTITION OF t_partition_list_0062 FOR VALUES IN (20);

-- step2: 插入数据; expect: 成功
INSERT INTO t_partition_list_0062 VALUES (10, '张三', 25);
INSERT INTO t_partition_list_0062 VALUES (10, '张三', 26);
INSERT INTO t_partition_list_0062 VALUES (20, '张三', 27);
INSERT INTO t_partition_list_0062 VALUES (20, '张三', 28);

-- step3: 创建普通表; expect: 成功
DROP TABLE IF EXISTS exchange_tab;

CREATE TABLE exchange_tab (
    id   INT,
    age  INT
);

-- step4: 插入数据; expect: 成功
INSERT INTO exchange_tab VALUES (10, 25);
INSERT INTO exchange_tab VALUES (10, 26);

-- step5: 交换数据（合理报错）
-- 尝试交换分区 p1 和普通表 exchange_tab 的数据
ALTER TABLE t_partition_list_0062 DETACH PARTITION t_partition_list_0062_p1;

--将普通表 exchange_tab 附加为分区 p1
ALTER TABLE t_partition_list_0062 ATTACH PARTITION exchange_tab FOR VALUES IN (10);

-- step6: 查看数据; expect: 成功
SELECT * FROM exchange_tab;
SELECT * FROM t_partition_list_0062 ORDER BY id ASC;

-- step7: 清理环境; expect: 成功
DROP TABLE IF EXISTS t_partition_list_0062;
DROP TABLE IF EXISTS exchange_tab;
