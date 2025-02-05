-- @owner: guochongtao
-- @testpoint: 分区表中添加新的字段，删除一个或多个字段，重命名分区名称，修改字段名称，修改非分区键数据类型

--step1:创建list分区表;expect:成功
DROP TABLE IF EXISTS t_partition_list_0045;
CREATE TABLE t_partition_list_0045 (
    p_id INT,
    p_name VARCHAR,
    p_age INT
)
PARTITION BY LIST (p_id);

-- 创建具体的分区
CREATE TABLE t_partition_list_0045_part_1 PARTITION OF t_partition_list_0045 FOR VALUES IN (10);
CREATE TABLE t_partition_list_0045_part_2 PARTITION OF t_partition_list_0045 FOR VALUES IN (20);
CREATE TABLE t_partition_list_0045_part_3 PARTITION OF t_partition_list_0045 FOR VALUES IN (30);

-- Step 2: 增加新字段; expect:成功
ALTER TABLE t_partition_list_0045 ADD COLUMN p_stu VARCHAR;
ALTER TABLE t_partition_list_0045 ADD COLUMN p_address VARCHAR;

-- Step 3: 查看分区表数据; expect:成功
SELECT * FROM t_partition_list_0045;

-- Step 4: 重命名分区名称; expect:成功
ALTER TABLE t_partition_list_0045_part_3 RENAME TO t_partition_list_0045_part_4;

-- Step 5: 查看分区表数据; expect:成功
SELECT
    c.relname AS partition_name,
    pg_get_expr(c.relpartbound, c.oid) AS partition_boundary
FROM
    pg_class c
JOIN
    pg_inherits i ON c.oid = i.inhrelid
WHERE
    i.inhparent = 't_partition_list_0045'::regclass
ORDER BY
    partition_name ASC;

-- Step 6: 修改字段名称; expect:成功
ALTER TABLE t_partition_list_0045 RENAME COLUMN p_name TO p_add;

-- Step 7: 修改非分区键数据类型; expect:成功
ALTER TABLE t_partition_list_0045 ALTER COLUMN p_add TYPE INT USING p_add::INT;

-- Step 8: 查看分区表数据; expect:成功
SELECT * FROM t_partition_list_0045;

-- Step 9: 清理环境; expect:成功
DROP TABLE t_partition_list_0045;
