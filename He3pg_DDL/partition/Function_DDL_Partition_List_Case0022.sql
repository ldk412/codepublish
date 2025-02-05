-- @owner: guochongtao
-- @testpoint: 参数填充因子为10

--step1:创建list分区表填充因子为10，expect成功
DROP TABLE IF EXISTS t_partition_list_0022;
CREATE TABLE t_partition_list_0022 (
    p_id int,
    p_name varchar,
    p_age int
) PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0022_part_1 PARTITION OF t_partition_list_0022 
    FOR VALUES IN (10) WITH (fillfactor = 10);  
CREATE TABLE t_partition_list_0022_part_2 PARTITION OF t_partition_list_0022 
    FOR VALUES IN (20) WITH (fillfactor = 10);
CREATE TABLE t_partition_list_0022_part_3 PARTITION OF t_partition_list_0022 
    FOR VALUES IN (30) WITH (fillfactor = 10);

--step2: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0022;  


