-- @owner: guochongtao
-- @testpoint: 创建普通list分区表，验证支持的数据类型（时间日期类型）

--支持的时间日期类型timestamp without time zone
DROP TABLE IF EXISTS partition_list_tab_t1;
CREATE TABLE partition_list_tab_t1 (
    p_id INT,
    p_name CHAR,
    p_date TIMESTAMP WITHOUT TIME ZONE
)
PARTITION BY LIST (p_date);

-- 创建具体的分区
CREATE TABLE partition_list_tab_t1_part1 PARTITION OF partition_list_tab_t1
FOR VALUES IN ('2021-05-02');

CREATE TABLE partition_list_tab_t1_part2 PARTITION OF partition_list_tab_t1
FOR VALUES IN ('2021-06-02');

-- 支持的时间日期类型 timestamp with time zone
DROP TABLE IF EXISTS partition_list_tab_t2;
CREATE TABLE partition_list_tab_t2 (
    p_id INT,
    p_name CHAR,
    p_date TIMESTAMP WITH TIME ZONE
)
PARTITION BY LIST (p_date);

-- 创建具体的分区
CREATE TABLE partition_list_tab_t2_part1 PARTITION OF partition_list_tab_t2
FOR VALUES IN ('2021-05-02 PST');

CREATE TABLE partition_list_tab_t2_part2 PARTITION OF partition_list_tab_t2
FOR VALUES IN ('2021-06-02 PST');

CREATE TABLE partition_list_tab_t2_part3 PARTITION OF partition_list_tab_t2
FOR VALUES IN ('2021-07-02 PST');

-- 支持的时间日期类型 date
DROP TABLE IF EXISTS partition_list_tab_t3;
CREATE TABLE partition_list_tab_t3 (
    p_id INT,
    p_name CHAR,
    p_date DATE
)
PARTITION BY LIST (p_date);

-- 创建具体的分区
CREATE TABLE partition_list_tab_t3_part1 PARTITION OF partition_list_tab_t3
FOR VALUES IN ('2021-05-02');

CREATE TABLE partition_list_tab_t3_part2 PARTITION OF partition_list_tab_t3
FOR VALUES IN ('2021-06-02');

CREATE TABLE partition_list_tab_t3_part3 PARTITION OF partition_list_tab_t3
FOR VALUES IN ('2021-07-02');

CREATE TABLE partition_list_tab_t3_part4 PARTITION OF partition_list_tab_t3
FOR VALUES IN ('2021-08-02');

CREATE TABLE partition_list_tab_t3_part5 PARTITION OF partition_list_tab_t3
FOR VALUES IN ('2021-09-02');

-- 清理环境
DROP TABLE IF EXISTS partition_list_tab_t1;
DROP TABLE IF EXISTS partition_list_tab_t2;
DROP TABLE IF EXISTS partition_list_tab_t3;
