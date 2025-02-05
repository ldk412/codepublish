-- @owner: guochongtao
-- @testpoint: 参数填充因子为9合理报错

--step1:创建分区表填充因子为9，expect失败
DROP TABLE IF EXISTS t_partition_list_0023;
CREATE TABLE t_partition_list_0023 (
    p_id int,
    p_name varchar,
    p_age int
) PARTITION BY LIST (p_id);

CREATE TABLE t_partition_list_0023_part_1 PARTITION OF t_partition_list_0023
    FOR VALUES IN (10) WITH (fillfactor = 9);  
CREATE TABLE t_partition_list_0023_part_2 PARTITION OF t_partition_list_0023
    FOR VALUES IN (20) WITH (fillfactor = 9);
CREATE TABLE t_partition_list_0023_part_3 PARTITION OF t_partition_list_0023 
    FOR VALUES IN (30) WITH (fillfactor = 9);

--step2: 清理环境
DROP TABLE IF EXISTS t_partition_list_0023;  



