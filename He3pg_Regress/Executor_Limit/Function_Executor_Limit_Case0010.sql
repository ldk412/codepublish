-- @testpoint: Regress, Function, Executor_Limit, NULL LIMIT 查询
-- @owner: sunhuiying 
--step1：创建表 int8_tbl；expect：成功
CREATE TABLE int8_tbl (
    id bigint,
    q1 bigint
);

--step2：插入测试数据；expect：成功
INSERT INTO int8_tbl (id, q1) VALUES
(1, 10), (2, 20), (3, 30), (4, 40), (5, 50);

--step3：查询 int8_tbl 表，LIMIT (CASE WHEN RANDOM() < 0.5 THEN NULL::BIGINT END)；expect：返回0行数据
SELECT * FROM int8_tbl LIMIT (CASE WHEN RANDOM() < 0.5 THEN NULL::BIGINT END);
-- expect: 返回0行数据

--step4：清理环境；expect：成功
DROP TABLE int8_tbl;