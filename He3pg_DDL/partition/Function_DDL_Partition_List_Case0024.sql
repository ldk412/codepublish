-- @owner: guochongtao
-- @testpoint: 参数填充因子为100

--step1:创建分区表填充因子为100，expect成功
DROP TABLE IF EXISTS t_partition_list_0024;
CREATE TABLE t_partition_list_0024 (
    p_id int,
    p_name varchar,
    p_age int
) PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0024_part_1 PARTITION OF t_partition_list_0024
    FOR VALUES IN (10) WITH (fillfactor = 100);  
CREATE TABLE t_partition_list_0024_part_2 PARTITION OF t_partition_list_0024
    FOR VALUES IN (20) WITH (fillfactor = 100);
CREATE TABLE t_partition_list_0024_part_3 PARTITION OF t_partition_list_0024
    FOR VALUES IN (30) WITH (fillfactor = 100);

--step2: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0024; 