-- @owner: guochongtao
-- @testpoint: list分区表上以truncate方式创建触发器

--step1：创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0049_01;
CREATE TABLE t_partition_list_0049_01 (p_id int, p_name varchar)
PARTITION BY LIST (p_id);

-- 创建分区
CREATE TABLE t_partition_list_0049_01_p1 PARTITION OF t_partition_list_0049_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0049_01_p2 PARTITION OF t_partition_list_0049_01 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0049_01_p3 PARTITION OF t_partition_list_0049_01 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0049_01_p4 PARTITION OF t_partition_list_0049_01 FOR VALUES IN (40);

-- step2：创建普通表, expect成功
DROP TABLE IF EXISTS t_partition_list_0049_02;
CREATE TABLE t_partition_list_0049_02 (p_id int, p_name varchar);

-- step3：向list分区表中插入数据, expect成功
DO $$
BEGIN
  FOR i IN 1..3 LOOP
    INSERT INTO t_partition_list_0049_01 (p_id, p_name) VALUES (10, 'a'), (20, 'b'), (30, 'c'), (40, 'd');
  END LOOP;
END;
$$;
/

-- step4：创建自定义函数来执行 TRUNCATE 并插入记录, expect成功
CREATE OR REPLACE FUNCTION truncate_and_insert() RETURNS void AS
$$
BEGIN
  -- 清空分区表
  TRUNCATE TABLE t_partition_list_0049_01;

  -- 插入记录到普通表
  INSERT INTO t_partition_list_0049_02 VALUES (1, 'Truncated');
END;
$$ LANGUAGE plpgsql;
/

-- step5：调用自定义函数, expect成功
SELECT truncate_and_insert();

-- step6：查看结果, expect成功
SELECT * FROM t_partition_list_0049_01 ORDER BY p_id ASC;
SELECT * FROM t_partition_list_0049_02 ORDER BY p_id ASC;

-- step7：清理环境, expect成功
DROP TABLE t_partition_list_0049_01;
DROP TABLE t_partition_list_0049_02;
DROP FUNCTION truncate_and_insert();