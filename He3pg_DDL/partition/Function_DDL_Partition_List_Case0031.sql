-- @owner: guochongtao
-- @testpoint: 分区个数大于1时删除分区

--step1:创建分区表，expect成功
DROP TABLE IF EXISTS t_partition_list_0031;
CREATE TABLE t_partition_list_0031 (
    p_id int,
    p_name varchar,
    p_age int
) PARTITION BY LIST (p_id);

-- 创建子分区表
CREATE TABLE t_partition_list_0031_part_1 PARTITION OF t_partition_list_0031 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0031_part_2 PARTITION OF t_partition_list_0031 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0031_part_3 PARTITION OF t_partition_list_0031 FOR VALUES IN (30);

--step2:删除分区，expect成功
DROP TABLE t_partition_list_0031_part_3; 

--step3:查看分区信息，expect成功
SELECT
    c.relname AS partition_name,
    pg_get_expr(c.relpartbound, c.oid) AS partition_boundary
FROM
    pg_class c
JOIN
    pg_inherits i ON c.oid = i.inhrelid
WHERE
    i.inhparent = 't_partition_list_0031'::regclass
ORDER BY
    partition_name;

--step4:清理环境，expect成功
DROP TABLE t_partition_list_0031;