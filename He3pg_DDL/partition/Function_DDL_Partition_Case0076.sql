-- @owner: guochongtao
-- @testpoint: 建立分区表并插入数据，然后对该分区表中的一个分区循环做split和merge一段时间后，执行vacuum freeze pg_partition

--step1:创建分区表; expect:成功
-- 删除已存在的表（如果存在）
DROP TABLE IF EXISTS t_partition_0076;

-- 创建分区表
CREATE TABLE t_partition_0076 (
    ca_address_sk INTEGER NOT NULL,
    ca_address_id CHARACTER(16)
)
PARTITION BY RANGE (ca_address_sk);

-- 创建分区
CREATE TABLE t_partition_0076_p1 PARTITION OF t_partition_0076 FOR VALUES FROM (MINVALUE) TO (10000);
CREATE TABLE t_partition_0076_p2 PARTITION OF t_partition_0076 FOR VALUES FROM (10000) TO (20000);
CREATE TABLE t_partition_0076_p3 PARTITION OF t_partition_0076 FOR VALUES FROM (20000) TO (30000);
CREATE TABLE t_partition_0076_p4 PARTITION OF t_partition_0076 FOR VALUES FROM (30000) TO (40000);
CREATE TABLE t_partition_0076_p5 PARTITION OF t_partition_0076 FOR VALUES FROM (40000) TO (MAXVALUE);

-- 创建存储过程，插入数据
CREATE OR REPLACE PROCEDURE p_partition_0076_01()
AS $$
BEGIN
    FOR i IN 0..200000 LOOP
        INSERT INTO t_partition_0076 VALUES (i, 'a_' || i);
    END LOOP;
END;
$$ LANGUAGE plpgsql;
/

-- 调用存储过程
CALL p_partition_0076_01();

-- 创建存储过程，对分区进行拆分和合并
CREATE OR REPLACE PROCEDURE p_partition_0076_02()
AS $$
BEGIN
    FOR i IN 0..20 LOOP
        -- 拆分分区 p5
        ALTER TABLE t_partition_0076 DETACH PARTITION t_partition_0076_p5;
        CREATE TABLE t_partition_0076_p6 PARTITION OF t_partition_0076 FOR VALUES FROM (40000) TO (50000);
        CREATE TABLE t_partition_0076_p7 PARTITION OF t_partition_0076 FOR VALUES FROM (50000) TO (MAXVALUE);
        INSERT INTO t_partition_0076_p6 SELECT * FROM t_partition_0076_p5 WHERE ca_address_sk < 50000;
        INSERT INTO t_partition_0076_p7 SELECT * FROM t_partition_0076_p5 WHERE ca_address_sk >= 50000;
        DROP TABLE t_partition_0076_p5;

        -- 合并分区 p6 和 p7 回 p5
        ALTER TABLE t_partition_0076 DETACH PARTITION t_partition_0076_p6;
        ALTER TABLE t_partition_0076 DETACH PARTITION t_partition_0076_p7;
        CREATE TABLE t_partition_0076_p5 PARTITION OF t_partition_0076 FOR VALUES FROM (40000) TO (MAXVALUE);
        INSERT INTO t_partition_0076_p5 SELECT * FROM t_partition_0076_p6;
        INSERT INTO t_partition_0076_p5 SELECT * FROM t_partition_0076_p7;
        DROP TABLE t_partition_0076_p6;
        DROP TABLE t_partition_0076_p7;
    END LOOP;
END;
$$ LANGUAGE plpgsql;
/

-- 调用存储过程
CALL p_partition_0076_02();

-- 对整个表执行 VACUUM FREEZE
VACUUM FREEZE t_partition_0076;

-- 删除表和存储过程
DROP TABLE t_partition_0076 CASCADE;
DROP PROCEDURE p_partition_0076_01;
DROP PROCEDURE p_partition_0076_02;