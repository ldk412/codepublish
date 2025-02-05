-- @owner: guochongtao
-- @testpoint: 参数填充因子为101合理报错

--step1:创建分区表填充因子为101，expect失败
DROP TABLE IF EXISTS t_partition_list_0025;
CREATE TABLE t_partition_list_0025 (
    p_id int,
    p_name varchar,
    p_age int
) PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0025_part_1 PARTITION OF t_partition_list_0025
    FOR VALUES IN (10) WITH (fillfactor = 101);  
CREATE TABLE t_partition_list_0025_part_2 PARTITION OF t_partition_list_0025
    FOR VALUES IN (20) WITH (fillfactor = 101);
CREATE TABLE t_partition_list_0025_part_3 PARTITION OF t_partition_list_0025
    FOR VALUES IN (30) WITH (fillfactor = 101);

--step2: 清理环境，expect成功
DROP TABLE IF EXISTS t_partition_list_0025; 


