-- @owner: guochongtao
-- @testpoint: list分区表上以delete方式创建触发器

--step1：创建list分区表,expect成功
DROP TABLE IF EXISTS t_partition_list_0048_01;
CREATE TABLE t_partition_list_0048_01 (p_id int, p_name varchar)
PARTITION BY LIST (p_id);

-- 创建分区
CREATE TABLE t_partition_list_0048_01_p1 PARTITION OF t_partition_list_0048_01 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0048_01_p2 PARTITION OF t_partition_list_0048_01 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0048_01_p3 PARTITION OF t_partition_list_0048_01 FOR VALUES IN (30);
CREATE TABLE t_partition_list_0048_01_p4 PARTITION OF t_partition_list_0048_01 FOR VALUES IN (40);

-- step2：创建普通表, expect成功
DROP TABLE IF EXISTS t_partition_list_0048_02;
CREATE TABLE t_partition_list_0048_02 (p_id int, p_name varchar);

-- step3：向list分区表中插入数据, expect成功
DO $$
BEGIN
  FOR i IN 1..3 LOOP
    INSERT INTO t_partition_list_0048_01 (p_id, p_name) VALUES (10, 'a'), (20, 'b'), (30, 'c'), (40, 'd');
  END LOOP;
END;
$$;
/

-- step4：向普通表中插入数据, expect成功
INSERT INTO t_partition_list_0048_02 (p_id, p_name) VALUES (10, 'wang');

-- step5：创建触发器函数, expect成功
CREATE OR REPLACE FUNCTION delete_func() RETURNS TRIGGER AS
$$
BEGIN
  -- 删除普通表中对应的记录
  DELETE FROM t_partition_list_0048_02 WHERE p_id = OLD.p_id;
  RETURN OLD; -- 对于 AFTER 触发器，通常返回 OLD
END;
$$ LANGUAGE plpgsql;
/

-- step6：创建delete触发器, expect成功
CREATE TRIGGER delete_trigger
AFTER DELETE ON t_partition_list_0048_01
FOR EACH ROW
EXECUTE FUNCTION delete_func();

-- step7: delete数据, expect成功
DELETE FROM t_partition_list_0048_01 WHERE p_id = 10;

-- step8：查看触发器是否生效, expect成功
SELECT * FROM t_partition_list_0048_01 ORDER BY p_id ASC;
SELECT * FROM t_partition_list_0048_02 ORDER BY p_id ASC;

-- step9：清理环境, expect成功
DROP TABLE t_partition_list_0048_01;
DROP TABLE t_partition_list_0048_02;
DROP FUNCTION delete_func();

